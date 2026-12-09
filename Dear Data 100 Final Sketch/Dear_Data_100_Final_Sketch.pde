// Inspiration:
// Particle representation inspired by "Spheres on a Sphere"
// by Richard Bourne, based on an original work by Gerd Plat.
// https://openprocessing.org/@bourneidentity/816676
//
// The sphere was my original design choice.
// I adapted the particle concept to represent my music data.
Table musicData;
ArrayList<Particle> particles;
Sphere sphere;

void setup() {
  fullScreen(P3D);
  musicData = loadTable("music_data.csv", "header");
  particles = new ArrayList<Particle>();
  for (TableRow row : musicData.rows()) {
    float duration = row.getFloat("Duration");
    String genre = row.getString("Genre");
    String mood = row.getString("Mood");
    String timeOfDay = row.getString("TimeOfDay");

    Particle p = new Particle(duration, genre, mood, timeOfDay);
    particles.add(p);
  }
  sphere = new Sphere(particles, 300);
  sphere.arrangeParticles();
}

void draw() {
  background(8);
  translate(width/2, height/2, 0);
  sphere.display();
}
