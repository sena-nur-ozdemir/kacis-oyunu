Player player;
ArrayList<Obstacle> obstacles;
boolean gameOver = false;
int score = 0;

void setup() {
  size(800, 400);
  player = new Player();
  obstacles = new ArrayList<Obstacle>();
  frameRate(60);
}

void draw() {
  background(255);
  
  if (!gameOver) {
    player.update();
    player.display();
    
    if (frameCount % 50 == 0) {
      obstacles.add(new Obstacle());
      score++;
    }

    for (int i = obstacles.size() - 1; i >= 0; i--) {
      Obstacle ob = obstacles.get(i);
      ob.update();
      ob.display();

      if (player.hits(ob)) {
        gameOver = true;
      }

      if (ob.offscreen()) {
        obstacles.remove(i);
      }
    }

    fill(0);
    textSize(20);
    text("Skor: " + score, 10, 30);
    
  } else {
    fill(255, 0, 0);
    textSize(40);
    text("Game Over", width / 2 - 100, height / 2);
    
    textSize(20);
    text("Skor: " + score, width / 2 - 60, height / 2 + 40);
    text("Tekrar baslamak icin R'ye bas", width / 2 - 140, height / 2 + 80);
  }
}

void keyPressed() {

  // Eğer oyun bittiyse
  if (gameOver) {
    if (key == 'r' || key == 'R') {
      resetGame();
    }
    return; 
  }

  // Oyun devam ediyorsa
  if (keyCode == LEFT) player.move(-1);
  if (keyCode == RIGHT) player.move(1);
  if (key == ' ') player.jump();
}

class Player {
  float x, y, w, h, vy;
  boolean onGround;

  Player() {
    x = 100;
    y = height - 50;
    w = 30;
    h = 30;
    vy = 0;
    onGround = true;
  }

  void update() {
    y += vy;
    vy += 1;

    if (y >= height - h) {
      y = height - h;
      vy = 0;
      onGround = true;
    }
  }

void display() {
  // Tavşan kulakları
  fill(200); // gri
  ellipse(x + w * 0.25, y - h * 0.5, w * 0.3, h);  // sol kulak
  ellipse(x + w * 0.75, y - h * 0.5, w * 0.3, h);  // sağ kulak

  // Tavşan kafası
  fill(255);  // beyaz
  ellipse(x + w/2, y + h/4, w, h);  // kafa

  // Tavşan gövdesi
  ellipse(x + w/2, y + h + h/4, w * 1.2, h);  // gövde

  // Gözler
  fill(0);
  ellipse(x + w * 0.35, y + h/4, 5, 5); // sol göz
  ellipse(x + w * 0.65, y + h/4, 5, 5); // sağ göz

  // Burun
  fill(255, 100, 150);  // pembe
  triangle(x + w/2, y + h/3, x + w/2 - 4, y + h/3 + 6, x + w/2 + 4, y + h/3 + 6);
}

  void move(int dir) {
    x += dir * 10;
  }

  void jump() {
    if (onGround) {
      vy = -15;
      onGround = false;
    }
  }

  boolean hits(Obstacle ob) {
    return (x < ob.x + ob.w && x + w > ob.x && y < ob.y + ob.h && y + h > ob.y);
  }
}

class Obstacle {
  float x, y, w, h, speed;

  Obstacle() {
    w = random(10, 20);
    h = random(30, 80);
    x = width;
    y = height - h;
    speed = 5;
  }

  void update() {
    x -= speed;
  }

  void display() {
    fill(200, 0, 0);
    rect(x, y, w, h);
  }

  boolean offscreen() {
    return x + w < 0;
  }
}
void resetGame() {
  player = new Player();
  obstacles.clear();
  score = 0;
  gameOver = false;
}
