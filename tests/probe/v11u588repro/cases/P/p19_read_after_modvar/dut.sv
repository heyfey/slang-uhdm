module top;
int arr[4];
int s;
int i;
initial begin foreach (arr[i]) s = s + i; s = i; end
endmodule
