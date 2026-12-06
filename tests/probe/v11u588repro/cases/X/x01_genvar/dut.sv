module top;
int arr[4];
int s;
genvar i;
initial foreach (arr[i]) s = s + i;
endmodule
