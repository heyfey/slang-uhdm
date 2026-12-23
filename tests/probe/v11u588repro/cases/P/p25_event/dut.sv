module top;
int arr[4];
int s;
logic e[4];
initial foreach (arr[i]) @(e[i]) s = 1;
endmodule
