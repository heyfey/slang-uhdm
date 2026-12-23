module ch #(parameter N = 2);
int arr[N];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
module top;
ch #(2) u1();
ch #(3) u2();
endmodule
