module top;
task i(); endtask
int arr[4];
int s;
initial foreach (arr[i]) s = s + i;
endmodule
