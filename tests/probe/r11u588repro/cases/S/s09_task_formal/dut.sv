module top;
int arr[4];
int s;
task t(input int i); foreach (arr[i]) s = s + i; endtask
endmodule
