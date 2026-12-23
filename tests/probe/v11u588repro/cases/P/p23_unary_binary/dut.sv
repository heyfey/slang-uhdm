module top;
int arr[4];
int s;
initial foreach (arr[i]) s = -i * 2 + (i == 2);
endmodule
