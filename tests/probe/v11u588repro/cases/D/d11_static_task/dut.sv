module top;
int arr[4];
int s;
task static t(); foreach (arr[i]) s += i; endtask
initial t();
endmodule
