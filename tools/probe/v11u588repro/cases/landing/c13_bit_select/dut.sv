module top;
int a[4];
logic [7:0] v;
logic s;
initial foreach (a[i]) s = v[i];
endmodule
