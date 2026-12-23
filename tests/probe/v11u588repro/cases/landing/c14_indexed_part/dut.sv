module top;
int a[4];
logic [7:0] v;
logic [1:0] s;
initial foreach (a[i]) s = v[i +: 2];
endmodule
