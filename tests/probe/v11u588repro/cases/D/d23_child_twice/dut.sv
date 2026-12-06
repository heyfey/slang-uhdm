module ch;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
module top;
ch u1();
ch u2();
endmodule
