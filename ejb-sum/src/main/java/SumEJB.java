import jakarta.ejb.Stateless;

@Stateless
public class SumEJB {

    public int SumByEJB(int a, int b) {
        return a + b;
    }
}
