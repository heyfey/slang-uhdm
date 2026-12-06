module top;
int arr[4];
int s;
initial begin foreach (arr[i]) s = s + i; foreach (arr[i]) s = s - i; end
endmodule
