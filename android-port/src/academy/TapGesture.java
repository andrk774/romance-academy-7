package academy;

/** Tracks one gesture; cancelled/backgrounded touches must never become clicks. */
final class TapGesture {
    private int pointer = -1;
    private float x, y;
    void begin(int id, float startX, float startY) { pointer = id; x = startX; y = startY; }
    void cancel() { pointer = -1; }
    boolean finish(int id, float endX, float endY, float slop) {
        boolean accepted = pointer == id && pointer >= 0 && Math.hypot(endX - x, endY - y) <= slop;
        cancel();
        return accepted;
    }
}
