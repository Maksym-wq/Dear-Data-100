class Particle {
  float duration;
  String genre;
  String mood;
  String timeOfDay;
  float x;
  float y;
  float z;

  Particle(float duration, String genre, String mood, String timeOfDay) {
    this.duration = duration;
    this.genre = genre;
    this.mood = mood;
    this.timeOfDay = timeOfDay;
  }
  float getSize() {
    return map(duration, 8, 90, 3, 13);
  }

  color getColour() {
    switch (mood) {
    case "Energetic":
      return color(#F02727);
    case "Joyful":
      return color(#F5E63E);
    case "Sleepy":
      return color(#3292E3);
    case "Calm":
      return color(#BEC9D3);
    case "Stressed":
      return color(#FF9E00);
    case "Tired":
      return color(#24FAFF);
    case "Sad":
      return color(#803489);
    default:
      return color(255);
    }
  }

  void displayShape() {
    switch (genre) {
    case "Rap":
      ellipse(0, 0, getSize() * 2, getSize() * 2);
      break;
    case "Trap":
      beginShape();
      vertex(0, -getSize());
      vertex(getSize(), 0);
      vertex(0, getSize());
      vertex(-getSize(), 0);
      endShape(CLOSE);
      break;
    case "Synth-punk":
      beginShape();
      vertex(0, -getSize());
      vertex(getSize() * 0.3, -getSize() * 0.3);
      vertex(getSize(), 0);
      vertex(getSize() * 0.3, getSize() * 0.3);
      vertex(0, getSize());
      vertex(-getSize() * 0.3, getSize() * 0.3);
      vertex(-getSize(), 0);
      vertex(-getSize() * 0.3, -getSize() * 0.3);
      endShape(CLOSE);
      break;
    case "Indie Rock":
      triangle(0, -getSize(), -getSize(), getSize(), getSize(), getSize());
      break;
    case "Experimental electronic":
      beginShape();
      vertex(0, -getSize());
      vertex(getSize(), -getSize() * 0.5);
      vertex(getSize(), getSize() * 0.5);
      vertex(0, getSize());
      vertex(-getSize(), getSize() * 0.5);
      vertex(-getSize(), -getSize() * 0.5);
      endShape(CLOSE);
      break;
    }
  }
  void displayTimeMarker() {
    float markerSize = 5;
    float markerX = getSize() * 1.2;
    float markerY = -getSize() * 1.2;

    fill(getColour());
    noStroke();

    switch (timeOfDay) {

    case "Morning":
      ellipse(markerX, markerY, markerSize, markerSize);
      break;
    case "Afternoon":
      rect(
        markerX - markerSize / 2,
        markerY - markerSize / 2,
        markerSize,
        markerSize
        );
      break;
    case "Evening":
      triangle(
        markerX, markerY - markerSize / 2,
        markerX - markerSize / 2, markerY + markerSize / 2,
        markerX + markerSize / 2, markerY + markerSize / 2
        );
      break;
    }
  }
}
