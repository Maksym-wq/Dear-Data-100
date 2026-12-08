class Sphere {
  ArrayList<Particle> particles;
  float radius;
  float rotationAngle=0;

  Sphere(ArrayList<Particle> particles, float radius) {
    this.particles=particles;
    this.radius=radius;
  }

  void arrangeParticles() {
    for (int i=0; i<25; i++) {
      Particle p = particles.get(i);
      float horizontalAngle = map(i, 0, 24, 0, TWO_PI * 2);
      float verticalAngle = map(i, 0, 24, radians(85), radians(-85));
      float x = radius * cos(verticalAngle) * cos(horizontalAngle);
      float y = radius * sin(verticalAngle);
      float z = radius * cos(verticalAngle) * sin(horizontalAngle);
      p.x = x;
      p.y = y;
      p.z = z;
    }
    for (int i = 25; i<45; i++) {
      Particle p = particles.get(i);
      float horizontalAngle = map(i, 25, 44, 0, TWO_PI * 3);
      float verticalAngle = map(i, 25, 44, -HALF_PI, HALF_PI);
      float x = radius * cos(verticalAngle) * cos(horizontalAngle);
      float y = radius * sin(verticalAngle);
      float z = radius * cos(verticalAngle) * sin(horizontalAngle);
      p.x = x;
      p.y = y;
      p.z = z;
    }
    for (int i = 45; i<75; i++) {
      Particle p = particles.get(i);
      float horizontalAngle = map(i, 45, 74, 0, TWO_PI * 2.5);
      float verticalAngle = map(i, 45, 74, radians(50), radians(-50));
      float x = radius * cos(verticalAngle) * cos(horizontalAngle);
      float y = radius * sin(verticalAngle);
      float z = radius * cos(verticalAngle) * sin(horizontalAngle);
      p.x = x;
      p.y = y;
      p.z = z;
    }
    for (int i = 75; i<100; i++) {
      Particle p = particles.get(i);
      float horizontalAngle = map(i, 75, 99, 0, TWO_PI * 2);
      float verticalAngle = map(i, 75, 99, radians(-70), radians(70));
      float x = radius * cos(verticalAngle) * cos(horizontalAngle);
      float y = radius * sin(verticalAngle);
      float z = radius * cos(verticalAngle) * sin(horizontalAngle);
      p.x = x;
      p.y = y;
      p.z = z;
    }
  }
  void display() {
    rotateY(rotationAngle);
    for (int i = 0; i < 100; i++) {
      Particle p = particles.get(i);
      pushMatrix();
      translate(p.x, p.y, p.z);
      rotateY(-rotationAngle);
      fill(p.getColour());
      noStroke();
      p.displayShape();
      p.displayTimeMarker();
      popMatrix();
    }
    rotationAngle += 0.002;
  }
}
