# Ciclos da Natureza

Aplicativo educativo sobre o **ciclo da água** e o **ciclo do carbono**, feito para uma turma de **5º ano** do Ensino Fundamental.

**Grupo:** José e Pedro

## O que tem no app

- **Menu**: tela inicial com sol, nuvens e grama animados.
- **Ciclo da Água**: paisagem com 6 etapas (evaporação, condensação, precipitação, escoamento, infiltração e transpiração). Clique nos números para ver a explicação; bolinhas andam pelas setas mostrando o caminho da água.
- **Ciclo do Carbono**: 5 etapas (fotossíntese, respiração, queima, decomposição e oceanos), com o caminho do CO2 e do O2.
- **Quiz**: 10 perguntas sorteadas de um banco de 15, com alternativas embaralhadas, barra de progresso e resultado por assunto (com botão "Revisar").
- **Atitudes Sustentáveis**: 6 ações simples para o dia a dia.

## Como rodar

### No navegador (versão web)
Abra o arquivo `index.html` em qualquer navegador. Ele funciona sozinho, sem internet: as funções de desenho do Processing (fill, rect, ellipse, text...) foram recriadas dentro do próprio arquivo, no trecho "mini-p5".

Com o **GitHub Pages** ligado neste repositório (Settings → Pages → branch `main`), o app fica em:
https://congazezo.github.io/ciclosnatureza/

### No Processing
1. Instale o [Processing 4](https://processing.org/download).
2. Abra `CiclosDaNatureza/CiclosDaNatureza.pde`.
3. Clique em **Run**.

A pasta `CiclosDaNatureza` deve conter só esse arquivo.

## Arquivos

| Arquivo | O que é |
| --- | --- |
| `CiclosDaNatureza/CiclosDaNatureza.pde` | Versão em Processing (Java) |
| `index.html` | Versão web: o mesmo código traduzido para JavaScript, roda direto no navegador |

## Como foi feito

O código e os textos foram gerados com apoio de IA (Claude) e depois testados e ajustados pelo grupo, tela por tela.
