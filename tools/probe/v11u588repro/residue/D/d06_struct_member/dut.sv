module top;
struct {int a[4];} st;
int s;
initial foreach (st.a[i]) s = s + i;
endmodule
