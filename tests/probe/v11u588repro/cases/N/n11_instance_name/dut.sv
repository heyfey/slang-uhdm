module c; endmodule
module top;
int arr[4];
int s;
c i();
initial foreach (arr[i]) s = s + i;
endmodule
