module top;
int q[$];
int s;
initial foreach (q[i]) s = s + q[i] + i;
endmodule
