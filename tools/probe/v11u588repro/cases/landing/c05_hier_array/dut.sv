module child;
int arr[3];
endmodule
module top;
child c();
int s;
initial foreach (c.arr[i]) s = s + i;
endmodule
