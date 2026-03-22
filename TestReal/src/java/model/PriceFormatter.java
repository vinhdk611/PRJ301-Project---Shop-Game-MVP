
package model;

/**
 *
 * @author OS
 */
import java.text.NumberFormat;
import java.util.Locale;

public class PriceFormatter {
    public static String formatCurrency(double price) {
        NumberFormat formatter = NumberFormat.getInstance(new Locale("vi", "VN"));
        return formatter.format(price) + " VNĐ";
    }
}