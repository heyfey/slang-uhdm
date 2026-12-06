module top;
int a[4];
int s;
always @* foreach (a[i]) s = a[i] + i;
endmodule
