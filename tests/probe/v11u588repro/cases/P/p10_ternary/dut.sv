module top;
int arr[4];
int s;
initial foreach (arr[i]) s = i ? 1 : 2;
endmodule
