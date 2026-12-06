module top;
let i = 3;
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
