module top;
int arr[4];
int s;
initial begin int t; t = 0; foreach (arr[i]) t += i; s = t; end
endmodule
