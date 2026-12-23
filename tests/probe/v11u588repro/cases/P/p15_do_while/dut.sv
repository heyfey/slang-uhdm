module top;
int arr[4];
int s;
initial foreach (arr[i]) do s = s + 1; while (s < i);
endmodule
