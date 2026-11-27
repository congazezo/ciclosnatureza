// =====================================================================
//  CICLOS DA NATUREZA - Água e Carbono
//  Objeto educacional digital para o 5º ano do Ensino Fundamental
//  Grupo: José e Pedro
//  Feito em Processing 4 (modo Java).
// =====================================================================

// Telas: 0 = menu, 1 = ciclo da água, 2 = ciclo do carbono, 3 = quiz, 4 = atitudes
int tela = 0;
PFont fonte, fonteNegrito;

// ----------------------------- CICLO DA ÁGUA -------------------------
int etapaAgua = -1;

String[] nomesAgua = {
  "Evaporação", "Condensação", "Precipitação", "Escoamento", "Infiltração", "Transpiração"
};
String[] textosAgua = {
  "O Sol aquece a água dos mares, rios e lagos. A água vira vapor (um gás invisível) e sobe para o céu.",
  "Lá no alto é frio. O vapor esfria e vira gotinhas bem pequenas, que se juntam e formam as nuvens.",
  "Quando as gotinhas ficam pesadas demais, elas caem como chuva. Em lugares muito frios, caem como neve ou granizo.",
  "Parte da chuva corre por cima do chão e forma os rios, que levam a água de volta para o mar. O lixo jogado na rua vai junto!",
  "Outra parte da água entra no solo e vira água subterrânea. Asfalto e cimento demais não deixam a água entrar, e a cidade alaga.",
  "As plantas puxam água do solo pelas raízes e soltam vapor pelas folhas. Por isso as florestas ajudam a formar chuva!"
};
float[][] pontosAgua = {
  {170, 300},   // Evaporação
  {460, 90},    // Condensação
  {740, 235},   // Precipitação
  {560, 345},   // Escoamento
  {640, 425},   // Infiltração
  {360, 225}    // Transpiração
};

// --------------------------- CICLO DO CARBONO ------------------------
int etapaCarbono = -1;

String[] nomesCarbono = {
  "Fotossíntese", "Respiração", "Queima (combustão)", "Decomposição", "Oceanos"
};
String[] textosCarbono = {
  "As plantas tiram o gás carbônico (CO2) do ar e, com a luz do Sol e a água, fabricam o próprio alimento. Em troca, soltam oxigênio (O2).",
  "Animais e pessoas respiram: usam o oxigênio (O2) e soltam gás carbônico (CO2) de volta para o ar.",
  "Fábricas, carros e queimadas queimam combustível e soltam muito CO2. Quando há CO2 demais no ar, o planeta esquenta.",
  "Fungos e bactérias decompõem folhas e animais mortos. Assim, o carbono volta para o solo e para o ar.",
  "Os oceanos absorvem parte do CO2 do ar. As algas também fazem fotossíntese debaixo da água."
};
float[][] pontosCarbono = {
  {60, 215},    // Fotossíntese
  {330, 270},   // Respiração
  {690, 250},   // Queima
  {240, 430},   // Decomposição
  {800, 345}    // Oceanos
};

// --------------------------------- QUIZ ------------------------------
// 60 perguntas: 1 a 24 sobre a água, 25 a 48 sobre o carbono, 49 a 60 sobre atitudes
// (a posição da pergunta define o assunto dela, veja cicloDa())
// Em cada partida o quiz sorteia 30 delas (POR_PARTIDA).
String[] perguntas = {
  // ---- ÁGUA ----
  "O que faz a água dos rios e mares virar vapor?",
  "Como se chama quando o vapor esfria e forma as nuvens?",
  "Por que cidades com muito asfalto alagam mais?",
  "Para onde vai a água da chuva que entra no solo?",
  "Como se chama quando as plantas soltam vapor de água pelas folhas?",
  "Para onde os rios levam a água?",
  "Como se chama quando a água cai das nuvens?",
  "Do que são feitas as nuvens?",
  "Em qual estado a água está quando vira vapor?",
  "Como se chama a água no estado sólido?",
  "Quando a chuva cai num lugar muito frio, ela pode virar:",
  "Como se chama a água que fica guardada embaixo da terra?",
  "Quem dá a energia para o ciclo da água acontecer?",
  "O que acontece com o vapor quando sobe e encontra o ar frio?",
  "A quantidade de água do planeta muda com o ciclo da água?",
  "O que ajuda a água da chuva a entrar no solo?",
  "Por que as florestas ajudam a formar chuva?",
  "De onde vem a maior parte do vapor de água do ar?",
  "O que é o orvalho que aparece nas plantas de manhã?",
  "Por que não devemos jogar lixo nos rios?",
  "Para onde vai a água que escorre pelas ruas quando chove?",
  "O gelo derretendo no alto das montanhas vira:",
  "Qual destas atitudes economiza água?",
  "Como se chama o caminho da água entre o céu, a terra e o mar?",
  // ---- CARBONO ----
  "O que as plantas retiram do ar na fotossíntese?",
  "O que as plantas soltam no ar durante a fotossíntese?",
  "O que soltamos no ar quando respiramos?",
  "Quem decompõe as folhas e os animais mortos?",
  "Qual destas atividades solta MAIS gás carbônico no ar?",
  "O que pode acontecer quando há gás carbônico demais no ar?",
  "O que é o CO2?",
  "Do que as plantas precisam para fazer fotossíntese?",
  "Que gás nós respiramos para viver?",
  "Onde fica guardado muito carbono na natureza?",
  "O que acontece com o carbono quando uma floresta é queimada?",
  "Qual destes é um combustível que solta CO2 ao queimar?",
  "Quem também faz fotossíntese dentro do mar?",
  "O que os oceanos fazem com parte do CO2 do ar?",
  "Os animais conseguem fazer fotossíntese?",
  "Por que cortar muitas árvores faz mal ao ar?",
  "O que acontece com uma folha que cai no chão com o tempo?",
  "Qual destas coisas solta gás carbônico?",
  "O que as plantas fabricam na fotossíntese?",
  "Qual gás as fábricas soltam ao queimar combustível?",
  "Como se chama o caminho do carbono pelo ar, plantas e animais?",
  "Qual destes seres vivos tira CO2 do ar?",
  "O que as queimadas nas florestas fazem?",
  "Por que a energia do Sol (placas solares) ajuda o planeta?",
  // ---- ATITUDES ----
  "Por que jogar lixo na rua pode fazer a cidade alagar?",
  "Qual meio de transporte solta MENOS gás carbônico?",
  "Qual atitude ajuda o ciclo da água E o ciclo do carbono?",
  "O que fazer com o lixo reciclável?",
  "Qual banho economiza mais água?",
  "O que é compostagem?",
  "Por que apagar a luz quando sai do quarto?",
  "Qual atitude ajuda a cidade a não alagar?",
  "O que fazer com a água da chuva que cai no telhado?",
  "Qual garrafa é melhor para o meio ambiente?",
  "Para ir a uma escola perto de casa, o melhor é:",
  "Por que tirar da tomada os aparelhos que não estamos usando?"
};
String[][] opcoes = {
  // ---- ÁGUA ----
  {"O vento", "O calor do Sol", "A Lua"},
  {"Condensação", "Evaporação", "Infiltração"},
  {"Porque chove mais nelas", "Porque a água não consegue entrar no solo", "Porque elas têm mais rios"},
  {"Vira água subterrânea", "Some para sempre", "Vira gás carbônico"},
  {"Fotossíntese", "Transpiração", "Precipitação"},
  {"Para as nuvens", "Para dentro das árvores", "De volta para o mar"},
  {"Precipitação", "Evaporação", "Transpiração"},
  {"Fumaça das fábricas", "Gotinhas de água", "Algodão"},
  {"Sólido", "Líquido", "Gasoso"},
  {"Gelo", "Vapor", "Orvalho"},
  {"Fumaça", "Neve ou granizo", "Areia"},
  {"Água subterrânea", "Água do mar", "Água da nuvem"},
  {"A Lua", "O vento", "O Sol"},
  {"Esquenta ainda mais", "Esfria e vira gotinhas", "Some para sempre"},
  {"Não, ela só muda de lugar e de forma", "Sim, ela acaba todo ano", "Sim, ela dobra todo ano"},
  {"Asfalto", "Terra com plantas", "Cimento"},
  {"As plantas soltam vapor de água", "As árvores seguram as nuvens", "As folhas fazem vento"},
  {"Das geladeiras", "Das montanhas", "Dos mares e oceanos"},
  {"Suor das plantas", "Vapor que esfriou e virou gotinhas", "Chuva que ficou presa"},
  {"Porque deixa o rio mais rápido", "Porque faz chover mais", "Porque polui a água que usamos"},
  {"Para os bueiros e rios", "Direto para as nuvens", "Para dentro das casas"},
  {"Fumaça", "Água que desce para os rios", "Areia"},
  {"Banho bem demorado", "Lavar a calçada com mangueira", "Fechar a torneira ao escovar os dentes"},
  {"Ciclo da água", "Ciclo do carbono", "Cadeia alimentar"},
  // ---- CARBONO ----
  {"Gás carbônico (CO2)", "Oxigênio (O2)", "Vapor de água"},
  {"Oxigênio (O2)", "Gás carbônico (CO2)", "Fumaça"},
  {"Oxigênio (O2)", "Gás carbônico (CO2)", "Água da chuva"},
  {"Fungos e bactérias", "As nuvens", "Os peixes"},
  {"Plantar árvores", "Andar de bicicleta", "Queimar combustível nos carros"},
  {"O planeta esfria", "O planeta esquenta", "A chuva acaba para sempre"},
  {"Gás carbônico", "Água congelada", "Um tipo de pedra"},
  {"Só escuridão e frio", "Luz do Sol, água e gás carbônico", "Fumaça e lixo"},
  {"Gás carbônico", "Oxigênio", "Fumaça"},
  {"Nas árvores e florestas", "Nas nuvens de chuva", "No arco-íris"},
  {"Ele vira água", "Ele desaparece", "Ele vai para o ar como CO2"},
  {"Água", "Gasolina", "Areia"},
  {"As algas", "Os tubarões", "As pedras"},
  {"Transformam em sal", "Mandam para a Lua", "Absorvem"},
  {"Sim, todos os animais", "Não, só plantas e algas fazem", "Só os peixes"},
  {"O ar fica mais frio", "Sobra mais CO2 no ar", "As nuvens somem"},
  {"Vira pedra", "Se decompõe e vira parte do solo", "Vira plástico"},
  {"Um carro andando", "Uma pedra parada", "Um copo de água"},
  {"Pedras", "Plástico", "O próprio alimento"},
  {"Oxigênio", "Gás carbônico (CO2)", "Gás hélio"},
  {"Ciclo do carbono", "Ciclo da água", "Arco-íris"},
  {"Um cachorro", "Uma pessoa", "Uma árvore"},
  {"Soltam muito CO2 no ar", "Limpam o ar", "Fazem chover mais"},
  {"Esquenta o planeta", "Não queima combustível", "Gasta mais água"},
  // ---- ATITUDES ----
  {"O lixo entope os bueiros", "O lixo vira chuva", "O lixo esquenta o asfalto"},
  {"Carro", "Moto", "Bicicleta"},
  {"Jogar lixo no bueiro", "Plantar árvores e economizar água", "Deixar a torneira aberta"},
  {"Separar e levar para a reciclagem", "Jogar no rio", "Queimar no quintal"},
  {"Banho de uma hora", "Banho rápido, de uns 5 minutos", "Banho com o chuveiro sempre ligado"},
  {"Queimar o lixo", "Jogar lixo no mar", "Transformar restos de comida em adubo"},
  {"Para economizar energia", "Para a lâmpada descansar", "Para o quarto esfriar"},
  {"Jogar lixo na rua", "Plantar árvores e deixar áreas de terra", "Cimentar todos os quintais"},
  {"Guardar para regar plantas e lavar o chão", "Jogar no bueiro de propósito", "Nada, ela é suja demais"},
  {"Garrafinha de plástico nova todo dia", "Garrafa que dá para usar várias vezes", "Copo descartável a cada gole"},
  {"Ir de carro sozinho", "Ir de moto sozinho", "Ir a pé ou de bicicleta"},
  {"Economiza energia", "Faz o aparelho crescer", "Deixa a casa mais quente"}
};
// índice da resposta certa dentro de opcoes[q] (na ordem ORIGINAL, antes de embaralhar)
int[] respostas = {
  1, 0, 1, 0, 1, 2, 0, 1, 2, 0, 1, 0,
  2, 1, 0, 1, 0, 2, 1, 2, 0, 1, 2, 0,
  0, 0, 1, 0, 2, 1, 0, 1, 1, 0, 2, 1,
  0, 2, 1, 1, 1, 0, 2, 1, 0, 2, 0, 1,
  0, 2, 1, 0, 1, 2, 0, 1, 0, 1, 2, 0
};
String[] explicacoes = {
  // ---- ÁGUA ----
  "O calor do Sol esquenta a água e ela evapora.",
  "Na condensação, o vapor vira gotinhas que formam as nuvens.",
  "O asfalto impede a infiltração, então a água fica na rua.",
  "A água que infiltra fica guardada no solo: é a água subterrânea.",
  "Na transpiração, as plantas soltam vapor de água pelas folhas.",
  "Os rios correm para o mar e o ciclo começa de novo.",
  "Precipitação é a água caindo das nuvens: chuva, neve ou granizo.",
  "As nuvens são milhões de gotinhas de água bem pequenas.",
  "O vapor de água é a água no estado gasoso.",
  "Quando congela, a água vira gelo: o estado sólido.",
  "No frio, a água congela no caminho e cai como neve ou granizo.",
  "A água que infiltra no solo forma a água subterrânea.",
  "É o calor do Sol que faz a água evaporar e o ciclo girar.",
  "Lá em cima é frio: o vapor esfria e vira gotinhas (condensação).",
  "A água não acaba nem aumenta: ela só circula pelo planeta.",
  "Terra e plantas deixam a água infiltrar; asfalto e cimento não.",
  "Pela transpiração, as plantas mandam muito vapor para o ar.",
  "Os oceanos cobrem quase todo o planeta e evaporam muita água.",
  "À noite o ar esfria e o vapor vira gotinhas: é condensação.",
  "O lixo suja a água dos rios, que também é a água que bebemos.",
  "A água da rua escoa pelos bueiros e chega aos rios.",
  "O gelo derrete e escorre montanha abaixo, formando rios.",
  "Fechar a torneira evita desperdiçar litros de água.",
  "É o ciclo da água: evapora, condensa, chove e volta para o mar.",
  // ---- CARBONO ----
  "As plantas usam o CO2 do ar para fazer fotossíntese.",
  "Na fotossíntese, as plantas soltam o oxigênio que respiramos.",
  "Respiramos oxigênio e soltamos gás carbônico.",
  "Fungos e bactérias devolvem o carbono para o solo e o ar.",
  "Queimar combustível é uma das maiores fontes de CO2.",
  "Com CO2 demais, o ar segura mais calor e o planeta esquenta.",
  "CO2 é o gás carbônico, um gás invisível que fica no ar.",
  "Com luz, água e CO2, a planta fabrica o próprio alimento.",
  "Precisamos do oxigênio, que as plantas soltam no ar.",
  "As árvores guardam carbono no tronco, nos galhos e nas folhas.",
  "Ao queimar, o carbono das árvores sobe para o ar como CO2.",
  "A gasolina dos carros solta CO2 quando é queimada no motor.",
  "As algas fazem fotossíntese e soltam muito oxigênio.",
  "O mar absorve parte do CO2 do ar.",
  "Animais não fazem fotossíntese: eles comem para ter energia.",
  "Menos árvores tirando CO2 do ar faz o CO2 se acumular.",
  "Fungos e bactérias decompõem a folha e ela vira adubo.",
  "O motor do carro queima combustível e solta CO2.",
  "A fotossíntese é como a planta faz a sua comida.",
  "Queimar combustível nas fábricas solta CO2 no ar.",
  "É o ciclo do carbono: ar, plantas, animais, solo e de volta.",
  "Só plantas e algas tiram CO2 do ar, pela fotossíntese.",
  "As queimadas soltam muito CO2 e destroem as árvores.",
  "A placa solar gera energia sem queimar nada, sem soltar CO2.",
  // ---- ATITUDES ----
  "Bueiros entupidos não deixam a água da chuva escoar.",
  "A bicicleta não queima combustível, então não solta CO2.",
  "Árvores puxam CO2 e ajudam a chuva; economizar água protege rios.",
  "Reciclar evita lixo nos rios e fumaça no ar.",
  "Um banho rápido gasta muito menos água.",
  "Na compostagem, restos de comida viram adubo para as plantas.",
  "Economizar energia ajuda a soltar menos CO2.",
  "Árvores e terra deixam a água da chuva entrar no solo.",
  "Reaproveitar a água da chuva economiza água tratada.",
  "Uma garrafa reutilizável evita muito lixo de plástico.",
  "A pé ou de bicicleta você não solta CO2 nenhum.",
  "Aparelhos ligados na tomada gastam energia mesmo parados."
};

// Ciclos (para o resultado por assunto e o botão "Revisar")
String[] nomesCiclo = {"Ciclo da Água", "Ciclo do Carbono", "Atitudes"};
int[] telaDoCiclo = {1, 2, 4};
color[] coresCiclo;

// Estado da partida
final int POR_PARTIDA = 30;
int[] sorteadas;
int[][] ordemOp;
boolean[] acertouPos;
int pergunta = 0;
int escolha = -1;
int acertos = 0;
boolean quizFim = false;

// ------------------------------- ATITUDES ----------------------------
String[] atitudes = {
  "Feche a torneira enquanto escova os dentes.",
  "Não jogue lixo na rua: ele entope os bueiros e a cidade alaga.",
  "Plante árvores: elas puxam CO2 do ar e ajudam a formar chuva.",
  "Prefira ir a pé, de bicicleta ou de ônibus.",
  "Apague as luzes e desligue aparelhos que não estão em uso.",
  "Separe o lixo para reciclar e faça compostagem."
};
color[] coresAtitudes;

// =====================================================================
void setup() {
  size(900, 600);
  smooth(4);
  fonte = createFont("SansSerif", 18, true);
  fonteNegrito = createFont("SansSerif.bold", 18, true);
  textFont(fonte);
  coresAtitudes = new color[] {
    color(40, 130, 210), color(230, 120, 40), color(60, 160, 80),
    color(150, 90, 200), color(220, 180, 30), color(30, 160, 160)
  };
  coresCiclo = new color[] {
    color(40, 130, 210), color(60, 150, 80), color(140, 90, 190)
  };
  reiniciarQuiz();
}

void draw() {
  if (tela == 0) telaMenu();
  else if (tela == 1) telaAgua();
  else if (tela == 2) telaCarbono();
  else if (tela == 3) telaQuiz();
  else if (tela == 4) telaAtitudes();
}

// =============================== MENU ================================
void telaMenu() {
  gradiente(0, height, color(110, 185, 245), color(200, 240, 210));

  float nuvem1 = (frameCount * 0.4) % (width + 200) - 100;
  float nuvem2 = (frameCount * 0.25 + 500) % (width + 200) - 100;
  desenharNuvem(nuvem1, 60, 0.7, color(255, 230));
  desenharNuvem(nuvem2, 300, 0.9, color(255, 200));

  desenharSol(790, 90, 95);

  noStroke();
  fill(100, 170, 80);
  rect(0, 560, width, 40);
  stroke(70, 140, 60);
  strokeWeight(3);
  for (int x = 10; x < width; x += 20) {
    float balanco = sin(frameCount * 0.05 + x * 0.1) * 4;
    line(x, 562, x + balanco, 548);
  }
  strokeWeight(1);
  noStroke();

  textAlign(CENTER, CENTER);
  fill(20, 60, 110);
  textFont(fonteNegrito);
  textSize(52);
  text("Ciclos da Natureza", width / 2, 105);
  textFont(fonte);
  textSize(20);
  fill(30, 70, 110);
  text("Aprenda como a água e o carbono circulam na natureza", width / 2, 160);

  botao("Ciclo da Água", 300, 220, 300, 60, color(40, 130, 210));
  botao("Ciclo do Carbono", 300, 295, 300, 60, color(60, 150, 80));
  botao("Quiz", 300, 370, 300, 60, color(230, 130, 40));
  botao("Atitudes Sustentáveis", 300, 445, 300, 60, color(140, 90, 190));

  textSize(14);
  fill(255);
  text("Grupo: José e Pedro", width / 2, 580);
}

// =========================== CICLO DA ÁGUA ===========================
void telaAgua() {
  gradiente(0, 470, color(120, 190, 250), color(210, 238, 255));
  noStroke();

  desenharSol(75, 118, 78);

  fill(120, 140, 110);
  triangle(520, 385, 720, 150, 900, 385);
  fill(250);
  triangle(690, 185, 720, 150, 750, 185);

  fill(110, 170, 80);
  rect(320, 378, 580, 14);
  fill(150, 105, 60);
  rect(320, 392, 580, 78);
  fill(70, 110, 180, 140);
  rect(320, 452, 580, 18);
  fill(255, 220);
  textAlign(LEFT, CENTER);
  textSize(12);
  text("água subterrânea", 760, 461);

  fill(40, 120, 200);
  rect(0, 375, 330, 95);
  stroke(255, 150);
  strokeWeight(2);
  for (int i = 0; i < 6; i++) {
    float x = (i * 60 + frameCount * 0.6) % 340 - 10;
    float y = 395 + (i % 2) * 25;
    line(x, y, x + 25, y);
  }
  strokeWeight(1);
  noStroke();
  fill(255);
  textSize(14);
  text("Mar", 15, 455);

  noFill();
  stroke(60, 140, 220);
  strokeWeight(12);
  bezier(700, 190, 650, 300, 460, 330, 325, 385);
  strokeWeight(1);
  noStroke();

  fill(110, 75, 40);
  rect(412, 320, 16, 60);
  fill(50, 140, 60);
  ellipse(420, 305, 75, 70);
  ellipse(398, 318, 45, 40);
  ellipse(442, 318, 45, 40);

  desenharNuvem(610, 120, 1.0, color(255));
  desenharNuvem(220, 70, 0.6, color(255, 230));

  stroke(40, 110, 210);
  strokeWeight(2);
  for (int i = 0; i < 12; i++) {
    float x = 555 + i * 10;
    float y = 150 + (frameCount * 3 + i * 37) % 70;
    line(x, y, x - 2, y + 10);
  }
  strokeWeight(1);
  noStroke();

  color azul = color(30, 90, 170);
  seta(170, 360, 170, 170, azul);
  seta(170, 170, 530, 135, azul);
  seta(420, 265, 420, 170, azul);
  seta(510, 362, 450, 380, azul);
  seta(600, 392, 600, 445, azul);
  seta(700, 392, 700, 445, azul);

  color vapor = color(255);
  color gota = color(40, 110, 210);
  bolinhasNaSeta(170, 360, 170, 175, 3, 0.006, vapor);
  bolinhasNaSeta(170, 170, 525, 136, 3, 0.004, vapor);
  bolinhasNaSeta(420, 265, 420, 175, 2, 0.006, vapor);
  bolinhasNaSeta(510, 362, 455, 378, 2, 0.008, gota);
  bolinhasNaSeta(600, 392, 600, 440, 2, 0.008, gota);
  bolinhasNaSeta(700, 392, 700, 440, 2, 0.008, gota);

  for (int i = 0; i < pontosAgua.length; i++) {
    marcador(pontosAgua[i][0], pontosAgua[i][1], i + 1, nomesAgua[i], etapaAgua == i, color(40, 110, 200));
  }

  tituloTela("Ciclo da Água", color(40, 110, 200));
  botao("< Menu", 15, 15, 110, 40, color(70, 90, 120));

  if (etapaAgua < 0) {
    painelInfo("Vamos explorar!", "Clique nos números para descobrir cada etapa do ciclo da água. As bolinhas mostram o caminho da água. Ela nunca acaba: só muda de lugar e de forma.", color(40, 110, 200));
  } else {
    painelInfo((etapaAgua + 1) + ". " + nomesAgua[etapaAgua], textosAgua[etapaAgua], color(40, 110, 200));
  }
}

// ========================= CICLO DO CARBONO ==========================
void telaCarbono() {
  gradiente(0, 470, color(140, 195, 240), color(225, 240, 250));
  noStroke();

  fill(255, 255, 255, 70);
  rect(0, 40, width, 75);
  fill(60, 80, 110);
  textAlign(RIGHT, CENTER);
  textSize(13);
  text("Gás carbônico no ar", 885, 105);
  for (int i = 0; i < 10; i++) {
    float x = (180 + i * 70 + frameCount * 0.3) % (width + 40) - 20;
    float y = 70 + (i % 2) * 20 + sin(frameCount * 0.04 + i) * 4;
    desenharMolecula(x, y, "CO2", color(120, 120, 130));
  }

  desenharSol(865, 200, 56);

  fill(110, 170, 80);
  rect(0, 378, 700, 14);
  fill(150, 105, 60);
  rect(0, 392, 700, 78);
  fill(40, 120, 200);
  rect(700, 375, 200, 95);
  fill(40, 150, 90);
  for (int i = 0; i < 5; i++) {
    float ax = 725 + i * 38;
    float balanco = sin(frameCount * 0.05 + i) * 6;
    triangle(ax - 5, 470, ax + 5, 470, ax + balanco, 430);
  }

  fill(110, 75, 40);
  rect(138, 280, 24, 100);
  fill(45, 135, 55);
  ellipse(150, 240, 130, 110);
  ellipse(110, 270, 70, 60);
  ellipse(190, 270, 70, 60);

  desenharVaca(330, 340);

  fill(160, 110, 40);
  ellipse(225, 386, 40, 14);
  fill(235, 225, 200);
  rect(253, 372, 8, 14);
  fill(200, 50, 40);
  arc(257, 374, 30, 24, PI, TWO_PI);

  fill(130, 130, 140);
  rect(520, 290, 120, 90);
  fill(110, 110, 120);
  rect(600, 220, 22, 72);
  fill(255, 230, 120);
  rect(535, 320, 22, 20);
  rect(570, 320, 22, 20);
  fill(80);
  rect(605, 345, 25, 35);
  for (int i = 0; i < 4; i++) {
    float t = (frameCount * 0.008 + i * 0.25) % 1;
    float tamanho = 20 + t * 30;
    fill(90, 160 * (1 - t));
    ellipse(611 + t * 30, 215 - t * 90, tamanho, tamanho);
  }

  color cinza = color(90, 90, 100);
  color verde = color(40, 150, 70);
  seta(110, 125, 120, 185, cinza);
  seta(220, 260, 290, 320, verde);
  seta(390, 305, 420, 130, cinza);
  seta(655, 140, 700, 118, cinza);
  seta(258, 360, 270, 130, cinza);
  seta(790, 130, 790, 370, cinza);
  rotuloSeta("CO2", 95, 155, cinza);
  rotuloSeta("O2", 245, 275, verde);
  rotuloSeta("CO2", 420, 220, cinza);
  rotuloSeta("CO2", 240, 200, cinza);
  rotuloSeta("CO2", 720, 150, cinza);
  rotuloSeta("CO2", 815, 300, cinza);

  bolinhasNaSeta(110, 125, 119, 180, 2, 0.006, cinza);
  bolinhasNaSeta(220, 260, 285, 316, 2, 0.006, verde);
  bolinhasNaSeta(390, 305, 419, 135, 3, 0.005, cinza);
  bolinhasNaSeta(258, 360, 270, 135, 3, 0.004, cinza);
  bolinhasNaSeta(790, 130, 790, 365, 3, 0.005, cinza);

  for (int i = 0; i < pontosCarbono.length; i++) {
    marcador(pontosCarbono[i][0], pontosCarbono[i][1], i + 1, nomesCarbono[i], etapaCarbono == i, color(50, 140, 70));
  }

  tituloTela("Ciclo do Carbono", color(50, 140, 70));
  botao("< Menu", 15, 15, 110, 40, color(70, 90, 120));

  if (etapaCarbono < 0) {
    painelInfo("Vamos explorar!", "Clique nos números. As setas cinzas mostram o caminho do gás carbônico (CO2) e a seta verde mostra o oxigênio (O2). Veja as bolinhas andando!", color(50, 140, 70));
  } else {
    painelInfo((etapaCarbono + 1) + ". " + nomesCarbono[etapaCarbono], textosCarbono[etapaCarbono], color(50, 140, 70));
  }
}

// ================================ QUIZ ===============================
// Sorteia 30 das 60 perguntas, embaralha a ordem delas e das alternativas
void reiniciarQuiz() {
  IntList todas = new IntList();
  for (int i = 0; i < perguntas.length; i++) todas.append(i);
  todas.shuffle();

  sorteadas = new int[POR_PARTIDA];
  ordemOp = new int[POR_PARTIDA][3];
  acertouPos = new boolean[POR_PARTIDA];

  for (int p = 0; p < POR_PARTIDA; p++) {
    sorteadas[p] = todas.get(p);
    IntList o = new IntList();
    o.append(0);
    o.append(1);
    o.append(2);
    o.shuffle();
    for (int k = 0; k < 3; k++) ordemOp[p][k] = o.get(k);
  }

  pergunta = 0;
  escolha = -1;
  acertos = 0;
  quizFim = false;
}

// Qual ciclo é a pergunta q? 0 = água, 1 = carbono, 2 = atitudes
int cicloDa(int q) {
  if (q < 24) return 0;
  if (q < 48) return 1;
  return 2;
}

// Em qual botão (0 a 2) ficou a resposta certa da posição p?
int certaExibida(int p) {
  for (int i = 0; i < 3; i++) {
    if (ordemOp[p][i] == respostas[sorteadas[p]]) return i;
  }
  return 0;
}

int totalCiclo(int c) {
  int n = 0;
  for (int p = 0; p < POR_PARTIDA; p++) if (cicloDa(sorteadas[p]) == c) n++;
  return n;
}
int errosCiclo(int c) {
  int n = 0;
  for (int p = 0; p < POR_PARTIDA; p++) {
    if (cicloDa(sorteadas[p]) == c && !acertouPos[p]) n++;
  }
  return n;
}

void telaQuiz() {
  gradiente(0, height, color(255, 225, 170), color(255, 245, 225));
  botao("< Menu", 15, 15, 110, 40, color(70, 90, 120));
  tituloTela("Quiz dos Ciclos", color(220, 120, 30));

  if (quizFim) {
    telaResultadoQuiz();
    return;
  }

  int q = sorteadas[pergunta];

  // Barra de progresso
  float prog = (pergunta + (escolha >= 0 ? 1 : 0)) / (float) POR_PARTIDA;
  noStroke();
  fill(255, 200);
  rect(80, 72, 740, 14, 7);
  if (prog > 0) {
    fill(240, 150, 60);
    rect(80, 72, max(14, 740 * prog), 14, 7);
  }

  // Pergunta
  textAlign(CENTER, CENTER);
  fill(120, 80, 30);
  textSize(16);
  text("Pergunta " + (pergunta + 1) + " de " + POR_PARTIDA, width / 2, 105);
  noStroke();
  fill(255);
  rect(80, 125, 740, 90, 18);
  fill(50, 35, 20);
  textFont(fonteNegrito);
  textSize(24);
  text(perguntas[q], 100, 130, 700, 80);
  textFont(fonte);

  // Opções (na ordem embaralhada)
  int certa = certaExibida(pergunta);
  for (int i = 0; i < 3; i++) {
    float y = 240 + i * 75;
    color c = color(240, 150, 60);
    if (escolha >= 0) {
      if (i == certa) c = color(60, 170, 80);
      else if (i == escolha) c = color(210, 70, 60);
      else c = color(200, 180, 160);
    }
    botao(opcoes[q][ordemOp[pergunta][i]], 120, y, 660, 60, c);
  }

  // Resultado da escolha
  if (escolha >= 0) {
    boolean certo = escolha == certa;
    textAlign(LEFT, CENTER);
    fill(certo ? color(40, 130, 60) : color(180, 50, 40));
    textFont(fonteNegrito);
    textSize(20);
    text(certo ? "Acertou!" : "Quase!", 120, 485);
    textFont(fonte);
    textSize(16);
    fill(70, 50, 30);
    text(explicacoes[q], 120, 495, 480, 60);
    String txt = (pergunta == POR_PARTIDA - 1) ? "Ver resultado" : "Próxima >";
    botao(txt, 620, 495, 180, 55, color(70, 90, 120));
  }
}

void telaResultadoQuiz() {
  textAlign(CENTER, CENTER);
  fill(60, 40, 20);
  textFont(fonteNegrito);
  textSize(36);
  text("Você acertou " + acertos + " de " + POR_PARTIDA + "!", width / 2, 100);
  textFont(fonte);
  textSize(20);
  String msg;
  if (acertos == POR_PARTIDA) msg = "Incrível! Você é um guardião da natureza!";
  else if (acertos >= POR_PARTIDA * 0.7) msg = "Muito bem! Você entendeu os ciclos.";
  else msg = "Vamos revisar os ciclos e tentar de novo?";
  text(msg, width / 2, 145);

  // estrelas: o espaço entre elas diminui para caberem todas na tela
  float passo = min(40, 820.0 / POR_PARTIDA);
  for (int i = 0; i < POR_PARTIDA; i++) {
    estrela(width / 2 - (POR_PARTIDA - 1) * passo / 2 + i * passo, 185, passo * 0.38, i < acertos ? color(255, 190, 0) : color(220));
  }

  for (int c = 0; c < 3; c++) {
    float x = 40 + c * 280;
    float y = 215;
    int tot = totalCiclo(c);
    int erros = errosCiclo(c);

    noStroke();
    fill(255);
    rect(x, y, 260, 250, 16);
    fill(coresCiclo[c]);
    rect(x, y, 260, 40, 16);
    fill(255);
    textAlign(CENTER, CENTER);
    textFont(fonteNegrito);
    textSize(18);
    text(nomesCiclo[c], x + 130, y + 19);
    textFont(fonte);

    fill(60, 40, 20);
    textSize(16);
    if (tot == 0) {
      text("Nenhuma pergunta sorteada", x + 130, y + 62);
    } else {
      text("Acertou " + (tot - erros) + " de " + tot, x + 130, y + 62);
    }

    // Mostra até 3 perguntas erradas; se forem mais de 3, mostra 2 e um "+ X"
    // (assim o texto não encosta no botão "Revisar")
    int limite = erros > 3 ? 2 : 3;
    textAlign(LEFT, TOP);
    textSize(13);
    fill(150, 50, 40);
    int mostradas = 0;
    int extras = 0;
    for (int p = 0; p < POR_PARTIDA; p++) {
      if (cicloDa(sorteadas[p]) == c && !acertouPos[p]) {
        if (mostradas < limite) {
          text("• " + perguntas[sorteadas[p]], x + 14, y + 82 + mostradas * 38, 232, 36);
          mostradas++;
        } else {
          extras++;
        }
      }
    }
    if (extras > 0) {
      text("+ " + extras + " pergunta(s)", x + 14, y + 82 + limite * 38, 232, 20);
    }

    if (erros > 0) {
      botao("Revisar", x + 50, y + 200, 160, 38, coresCiclo[c]);
    } else if (tot > 0) {
      fill(40, 130, 60);
      textAlign(CENTER, CENTER);
      textFont(fonteNegrito);
      textSize(18);
      text("Perfeito!", x + 130, y + 150);
      textFont(fonte);
    }
  }

  botao("Jogar de novo", 250, 495, 190, 55, color(230, 130, 40));
  botao("Menu", 460, 495, 190, 55, color(70, 90, 120));
}

// ============================== ATITUDES =============================
void telaAtitudes() {
  gradiente(0, height, color(220, 205, 245), color(240, 250, 240));
  botao("< Menu", 15, 15, 110, 40, color(70, 90, 120));
  tituloTela("Atitudes Sustentáveis", color(130, 80, 180));

  textAlign(CENTER, CENTER);
  fill(70, 50, 100);
  textSize(17);
  text("Pequenas atitudes do dia a dia ajudam a água e o ar da nossa cidade!", width / 2, 100);

  for (int i = 0; i < atitudes.length; i++) {
    float x = (i % 2 == 0) ? 50 : 465;
    float y = 130 + (i / 2) * 135;
    noStroke();
    fill(255);
    rect(x, y, 385, 115, 18);
    fill(coresAtitudes[i]);
    ellipse(x + 50, y + 57, 60, 60);
    fill(255);
    textFont(fonteNegrito);
    textSize(26);
    textAlign(CENTER, CENTER);
    text(i + 1, x + 50, y + 55);
    textFont(fonte);
    fill(40, 40, 60);
    textSize(18);
    textAlign(LEFT, CENTER);
    text(atitudes[i], x + 95, y + 10, 270, 95);
  }
}

// ============================= CLIQUES ===============================
void mousePressed() {
  if (tela == 0) {
    if (sobre(300, 220, 300, 60)) tela = 1;
    else if (sobre(300, 295, 300, 60)) tela = 2;
    else if (sobre(300, 370, 300, 60)) { reiniciarQuiz(); tela = 3; }
    else if (sobre(300, 445, 300, 60)) tela = 4;
    return;
  }

  if (sobre(15, 15, 110, 40)) { tela = 0; return; }

  if (tela == 1) {
    for (int i = 0; i < pontosAgua.length; i++) {
      if (dist(mouseX, mouseY, pontosAgua[i][0], pontosAgua[i][1]) < 24) etapaAgua = i;
    }
  } else if (tela == 2) {
    for (int i = 0; i < pontosCarbono.length; i++) {
      if (dist(mouseX, mouseY, pontosCarbono[i][0], pontosCarbono[i][1]) < 24) etapaCarbono = i;
    }
  } else if (tela == 3) {
    if (quizFim) {
      for (int c = 0; c < 3; c++) {
        if (errosCiclo(c) > 0 && sobre(40 + c * 280 + 50, 215 + 200, 160, 38)) {
          tela = telaDoCiclo[c];
          return;
        }
      }
      if (sobre(250, 495, 190, 55)) reiniciarQuiz();
      else if (sobre(460, 495, 190, 55)) tela = 0;
      return;
    }
    if (escolha < 0) {
      for (int i = 0; i < 3; i++) {
        if (sobre(120, 240 + i * 75, 660, 60)) {
          escolha = i;
          if (i == certaExibida(pergunta)) {
            acertos++;
            acertouPos[pergunta] = true;
          }
        }
      }
    } else if (sobre(620, 495, 180, 55)) {
      pergunta++;
      escolha = -1;
      if (pergunta >= POR_PARTIDA) quizFim = true;
    }
  }
}

// ======================== FUNÇÕES DE DESENHO =========================
boolean sobre(float x, float y, float w, float h) {
  return mouseX >= x && mouseX <= x + w && mouseY >= y && mouseY <= y + h;
}

void botao(String txt, float x, float y, float w, float h, color c) {
  boolean s = sobre(x, y, w, h);
  noStroke();
  fill(s ? lerpColor(c, color(255), 0.2) : c);
  rect(x, y, w, h, 14);
  fill(255);
  textAlign(CENTER, CENTER);
  textFont(fonteNegrito);
  textSize(h > 45 ? 20 : 16);
  text(txt, x + w / 2, y + h / 2 - 2);
  textFont(fonte);
}

void gradiente(float y0, float y1, color c1, color c2) {
  for (int y = (int) y0; y < y1; y += 2) {
    stroke(lerpColor(c1, c2, (y - y0) / (y1 - y0)));
    line(0, y, width, y);
    line(0, y + 1, width, y + 1);
  }
  noStroke();
}

void tituloTela(String txt, color c) {
  textFont(fonteNegrito);
  textSize(26);
  float w = textWidth(txt) + 50;
  noStroke();
  fill(255, 230);
  rect(width / 2 - w / 2, 14, w, 46, 23);
  fill(c);
  textAlign(CENTER, CENTER);
  text(txt, width / 2, 35);
  textFont(fonte);
}

void painelInfo(String titulo, String texto, color c) {
  noStroke();
  fill(255);
  rect(0, 470, width, 130);
  fill(c);
  rect(0, 470, 10, 130);
  textAlign(LEFT, TOP);
  textFont(fonteNegrito);
  textSize(22);
  text(titulo, 30, 482);
  textFont(fonte);
  textSize(18);
  fill(40, 40, 50);
  text(texto, 30, 515, 840, 80);
}

void marcador(float x, float y, int n, String nome, boolean ativo, color c) {
  noStroke();
  fill(255, 150);
  ellipse(x, y, 44, 44);
  fill(ativo ? color(255, 190, 0) : c);
  ellipse(x, y, 34, 34);
  fill(255);
  textAlign(CENTER, CENTER);
  textFont(fonteNegrito);
  textSize(18);
  text(n, x, y - 1);
  textSize(13);
  float w = textWidth(nome) + 14;
  fill(255, 220);
  rect(x - w / 2, y + 22, w, 20, 10);
  fill(40, 40, 60);
  text(nome, x, y + 31);
  textFont(fonte);
}

void desenharSol(float x, float y, float d) {
  stroke(255, 200, 40);
  strokeWeight(4);
  for (int i = 0; i < 12; i++) {
    float ang = i * TWO_PI / 12 + frameCount * 0.01;
    line(x + cos(ang) * d * 0.6, y + sin(ang) * d * 0.6,
         x + cos(ang) * d * 0.8, y + sin(ang) * d * 0.8);
  }
  strokeWeight(1);
  noStroke();
  fill(255, 210, 40);
  ellipse(x, y, d, d);
}

void bolinhasNaSeta(float x1, float y1, float x2, float y2, int qtd, float vel, color c) {
  noStroke();
  for (int i = 0; i < qtd; i++) {
    float t = (frameCount * vel + i / (float) qtd) % 1;
    float x = lerp(x1, x2, t);
    float y = lerp(y1, y2, t);
    fill(c);
    ellipse(x, y, 10, 10);
  }
}

void seta(float x1, float y1, float x2, float y2, color c) {
  stroke(c);
  strokeWeight(3);
  line(x1, y1, x2, y2);
  float ang = atan2(y2 - y1, x2 - x1);
  noStroke();
  fill(c);
  triangle(x2, y2,
    x2 - cos(ang - 0.45) * 14, y2 - sin(ang - 0.45) * 14,
    x2 - cos(ang + 0.45) * 14, y2 - sin(ang + 0.45) * 14);
  strokeWeight(1);
}

void rotuloSeta(String txt, float x, float y, color c) {
  noStroke();
  fill(255, 230);
  rect(x - 22, y - 11, 44, 22, 11);
  fill(c);
  textAlign(CENTER, CENTER);
  textFont(fonteNegrito);
  textSize(13);
  text(txt, x, y - 1);
  textFont(fonte);
}

void desenharNuvem(float x, float y, float s, color c) {
  noStroke();
  fill(c);
  ellipse(x, y, 120 * s, 60 * s);
  ellipse(x - 45 * s, y + 10 * s, 70 * s, 45 * s);
  ellipse(x + 45 * s, y + 10 * s, 70 * s, 45 * s);
  ellipse(x - 15 * s, y - 20 * s, 70 * s, 55 * s);
  ellipse(x + 25 * s, y - 15 * s, 60 * s, 45 * s);
}

void desenharVaca(float x, float y) {
  noStroke();
  fill(250);
  rect(x - 40, y + 15, 10, 25);
  rect(x - 20, y + 15, 10, 25);
  rect(x + 15, y + 15, 10, 25);
  rect(x + 35, y + 15, 10, 25);
  ellipse(x, y, 110, 60);
  fill(40);
  ellipse(x - 20, y - 8, 25, 18);
  ellipse(x + 15, y + 10, 20, 14);
  fill(250);
  ellipse(x + 62, y - 18, 40, 34);
  fill(240, 170, 170);
  ellipse(x + 75, y - 10, 22, 16);
  fill(20);
  ellipse(x + 58, y - 24, 5, 5);
}

void desenharMolecula(float x, float y, String rotulo, color c) {
  noStroke();
  fill(c);
  ellipse(x, y, 30, 22);
  fill(255);
  textAlign(CENTER, CENTER);
  textSize(10);
  text(rotulo, x, y - 1);
}

void estrela(float x, float y, float r, color c) {
  noStroke();
  fill(c);
  beginShape();
  for (int i = 0; i < 10; i++) {
    float ang = -HALF_PI + i * PI / 5;
    float raio = (i % 2 == 0) ? r : r * 0.45;
    vertex(x + cos(ang) * raio, y + sin(ang) * raio);
  }
  endShape(CLOSE);
}

