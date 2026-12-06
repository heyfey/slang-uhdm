module top;
int arr[4];
int s;
initial foreach (arr[i]) if (i > 1) s = s + 1;
endmodule
