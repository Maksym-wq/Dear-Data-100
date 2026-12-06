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
      float verticalAngle = map(i, 0, 24, HALF_PI, -HALF_PI);
      float x = radius * cos(verticalAngle) * cos(horizontalAngle);
      float y = radius * sin(verticalAngle);
      float z = radius * cos(verticalAngle) * sin(horizontalAngle);

      p.x = x;
      p.y = y;
      p.z = z;
      
      println(p.x + ", " + p.y + ", " + p.z);
    }
  }
}
