package academy;

public final class TapGestureTest {
    private static void check(boolean value) { if (!value) throw new AssertionError(); }
    public static void main(String[] args) {
        TapGesture tap = new TapGesture();
        check(!tap.finish(0, 0, 0, 32));
        tap.begin(2, 10, 10); check(tap.finish(2, 11, 12, 32));
        check(!tap.finish(2, 11, 12, 32));
        tap.begin(2, 10, 10); tap.cancel(); check(!tap.finish(2, 10, 10, 32));
        tap.begin(2, 10, 10); check(!tap.finish(3, 10, 10, 32));
        tap.begin(2, 10, 10); check(!tap.finish(2, 100, 100, 32));
        System.out.println("TapGesture: 6 lifecycle/input checks passed");
    }
}
