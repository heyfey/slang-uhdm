module top;
int arr[4][3];
int s;
initial foreach (arr[i]) foreach (arr[i][j]) s = s + i + j;
endmodule
