import processing.sound.*;

AudioIn entrada;
Waveform onda;
Amplitude amplitude;

void setup() {
  size(800, 400);
  entrada = new AudioIn(this, 0);
  entrada.start();
  onda = new Waveform(this, 512);
  onda.input(entrada);
  amplitude = new Amplitude(this);
  amplitude.input(entrada);
}

void draw() {
  background(20);

  onda.analyze();
  float intensidade = amplitude.analyze();

  boolean semSinal = intensidade < 0.015;

  color corOnda;

  if (semSinal) {
    corOnda = color(120);       
  } else if (intensidade < 0.08) {
    corOnda = color(0, 255, 150);   
  } else if (intensidade < 0.18) {
    corOnda = color(255, 220, 0);   
  } else {
    corOnda = color(255, 70, 70);   
  }

  stroke(corOnda);
  noFill();

  beginShape();

  for (int i = 0; i < 512; i++) {
    float x = map(i, 0, 511, 0, width);
    float y = map(onda.data[i], -1, 1, 350, 120);

    vertex(x, y);
  }

  endShape();

  fill(255);
  noStroke();
  textSize(14);
  text("Intensidade do áudio:", 30, 25);

  fill(60);
  rect(30, 38, 250, 18);

  float largura = map(
    constrain(intensidade, 0, 0.30),
    0, 0.30,
    0, 250
  );

  fill(corOnda);
  rect(30, 38, largura, 18);

  noFill();
  stroke(180);
  rect(30, 38, 250, 18);

  fill(255);
  noStroke();

  fill(corOnda);
  textSize(16);

  if (semSinal) {
    text("SEM SINAL SIGNIFICATIVO", 320, 50);
  } else {
    text("SINAL DETECTADO", 320, 50);
  }
}
