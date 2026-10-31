package academy;

import java.awt.*;
import java.awt.event.*;
import java.nio.file.*;
import javax.swing.*;

public final class Main {
    private Main() { }
    public static void main(String[] args) {
        Path saveDirectory = SaveStore.defaultDirectory();
        boolean noAudio = false;
        for (int i = 0; i < args.length; i++) {
            if ("--no-audio".equals(args[i])) noAudio = true;
            else if ("--save-dir".equals(args[i]) && i + 1 < args.length) saveDirectory = Paths.get(args[++i]);
            else if ("--help".equals(args[i])) {
                System.out.println("Romance Academy 7 Java\n  --no-audio\n  --save-dir <directory>\nJava 8 or later. Space/click: dialogue; 1-3: choices; Esc: menu; M: sound.");
                return;
            } else { System.err.println("Unknown or incomplete option: " + args[i]); System.exit(2); }
        }
        if (GraphicsEnvironment.isHeadless()) {
            System.err.println("A desktop display is required. Use test.ps1 for headless verification.");
            System.exit(1); return;
        }
        final Path savePath = saveDirectory;
        final boolean silent = noAudio;
        SwingUtilities.invokeLater(() -> {
            try {
                UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
                SaveStore saves = new SaveStore(savePath);
                GameState state = saves.load();
                Assets assets = new Assets(); Story story = new Story();
                JFrame frame = new JFrame("Romance Academy 7 · Java Edition");
                GamePanel[] panel = new GamePanel[1];
                Runnable close = () -> {
                    panel[0].saveAndStop();
                    for (Window window : Window.getWindows()) window.dispose();
                };
                panel[0] = new GamePanel(assets, story, saves, state, silent, close);
                frame.setIconImage(assets.frame("spr_giffany_chibi", 0));
                frame.setDefaultCloseOperation(WindowConstants.DO_NOTHING_ON_CLOSE);
                frame.addWindowListener(new WindowAdapter() { @Override public void windowClosing(WindowEvent e) { close.run(); } });
                frame.setContentPane(panel[0]); frame.pack(); frame.setMinimumSize(new Dimension(685, 445));
                frame.setLocationRelativeTo(null); frame.setVisible(true); panel[0].start();
            } catch (Exception ex) {
                ex.printStackTrace();
                JOptionPane.showMessageDialog(null, ex.toString(), "Romance Academy 7: startup error", JOptionPane.ERROR_MESSAGE);
            }
        });
    }
}
