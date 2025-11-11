from datetime import datetime
from uuid import uuid4
from typing import Optional
from fastapi import APIRouter, Body, HTTPException, status, Query
from pydantic import UUID4
from sqlalchemy.exc import IntegrityError

from workout_api.atleta.schemas import AtletaIn, AtletaOut, AtletaUpdate, AtletaListOut
from workout_api.atleta.models import AtletaModel
from workout_api.categorias.models import CategoriaModel
from workout_api.categorias.schemas import CategoriaIn
from workout_api.centro_treinamento.models import CentroTreinamentoModel
from workout_api.centro_treinamento.schemas import CentroTreinamentoAtleta

from workout_api.contrib.dependencies import DatabaseDependency
from sqlalchemy.future import select
from sqlalchemy import func
from fastapi_pagination import LimitOffsetPage

router = APIRouter()

@router.post(
    '/', 
    summary='Criar um novo atleta',
    status_code=status.HTTP_201_CREATED,
    response_model=AtletaOut
)
async def post(
    db_session: DatabaseDependency, 
    atleta_in: AtletaIn = Body(...)
):
    categoria_nome = atleta_in.categoria.nome
    centro_treinamento_nome = atleta_in.centro_treinamento.nome

    categoria = (await db_session.execute(
        select(CategoriaModel).filter_by(nome=categoria_nome))
    ).scalars().first()
    
    if not categoria:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, 
            detail=f'A categoria {categoria_nome} não foi encontrada.'
        )
    
    centro_treinamento = (await db_session.execute(
        select(CentroTreinamentoModel).filter_by(nome=centro_treinamento_nome))
    ).scalars().first()
    
    if not centro_treinamento:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST, 
            detail=f'O centro de treinamento {centro_treinamento_nome} não foi encontrado.'
        )
    try:
        atleta_out = AtletaOut(id=uuid4(), created_at=datetime.utcnow(), **atleta_in.model_dump())
        atleta_model = AtletaModel(**atleta_out.model_dump(exclude={'categoria', 'centro_treinamento'}))

        atleta_model.categoria_id = categoria.pk_id
        atleta_model.centro_treinamento_id = centro_treinamento.pk_id
        
        db_session.add(atleta_model)
        await db_session.commit()
    except IntegrityError as e:
        await db_session.rollback()
        raise HTTPException(
            status_code=303, 
            detail=f'Já existe um atleta cadastrado com o cpf: {atleta_in.cpf}'
        )
    except Exception:
        await db_session.rollback()
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR, 
            detail='Ocorreu um erro ao inserir os dados no banco'
        )

    return atleta_out


@router.get(
    '/', 
    summary='Consultar todos os Atletas',
    status_code=status.HTTP_200_OK,
    response_model=LimitOffsetPage[AtletaListOut],
)
async def query(
    db_session: DatabaseDependency,
    nome: Optional[str] = Query(None, description='Filtrar por nome do atleta'),
    cpf: Optional[str] = Query(None, description='Filtrar por CPF do atleta'),
    limit: Optional[int] = Query(10, ge=1, le=100, description='Limite de itens por página'),
    offset: Optional[int] = Query(0, ge=0, description='Offset para paginação'),
) -> LimitOffsetPage[AtletaListOut]:
    # Query base
    query_stmt = select(AtletaModel)
    count_stmt = select(func.count(AtletaModel.pk_id))
    
    # Aplicar filtros
    if nome:
        query_stmt = query_stmt.filter(AtletaModel.nome.ilike(f'%{nome}%'))
        count_stmt = count_stmt.filter(AtletaModel.nome.ilike(f'%{nome}%'))
    if cpf:
        query_stmt = query_stmt.filter(AtletaModel.cpf == cpf)
        count_stmt = count_stmt.filter(AtletaModel.cpf == cpf)
    
    # Aplicar paginação
    query_stmt = query_stmt.offset(offset).limit(limit)
    
    # Executar queries
    total_result = await db_session.execute(count_stmt)
    total = total_result.scalar_one()
    
    atletas_result = await db_session.execute(query_stmt)
    atletas = atletas_result.scalars().all()
    
    # Converter para AtletaListOut
    items = []
    for atleta in atletas:
        categoria = CategoriaIn(nome=atleta.categoria.nome)
        centro_treinamento = CentroTreinamentoAtleta(nome=atleta.centro_treinamento.nome)
        
        atleta_list_out = AtletaListOut(
            nome=atleta.nome,
            centro_treinamento=centro_treinamento,
            categoria=categoria
        )
        items.append(atleta_list_out)
    
    # Criar resposta paginada
    return LimitOffsetPage(
        items=items,
        total=total,
        limit=limit,
        offset=offset
    )


@router.get(
    '/{id}', 
    summary='Consulta um Atleta pelo id',
    status_code=status.HTTP_200_OK,
    response_model=AtletaOut,
)
async def get(id: UUID4, db_session: DatabaseDependency) -> AtletaOut:
    atleta: AtletaOut = (
        await db_session.execute(select(AtletaModel).filter_by(id=id))
    ).scalars().first()

    if not atleta:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail=f'Atleta não encontrado no id: {id}'
        )
    
    return atleta


@router.patch(
    '/{id}', 
    summary='Editar um Atleta pelo id',
    status_code=status.HTTP_200_OK,
    response_model=AtletaOut,
)
async def patch(id: UUID4, db_session: DatabaseDependency, atleta_up: AtletaUpdate = Body(...)) -> AtletaOut:
    atleta: AtletaOut = (
        await db_session.execute(select(AtletaModel).filter_by(id=id))
    ).scalars().first()

    if not atleta:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail=f'Atleta não encontrado no id: {id}'
        )
    
    atleta_update = atleta_up.model_dump(exclude_unset=True)
    for key, value in atleta_update.items():
        setattr(atleta, key, value)

    await db_session.commit()
    await db_session.refresh(atleta)

    return atleta


@router.delete(
    '/{id}', 
    summary='Deletar um Atleta pelo id',
    status_code=status.HTTP_204_NO_CONTENT
)
async def delete(id: UUID4, db_session: DatabaseDependency) -> None:
    atleta: AtletaOut = (
        await db_session.execute(select(AtletaModel).filter_by(id=id))
    ).scalars().first()

    if not atleta:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, 
            detail=f'Atleta não encontrado no id: {id}'
        )
    
    await db_session.delete(atleta)
    await db_session.commit()
