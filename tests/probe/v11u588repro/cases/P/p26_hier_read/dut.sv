module c;
int i;
endmodule
module top;
int arr[4];
int s;
c u();
initial foreach (arr[i]) s = u.i + i;
endmodule
