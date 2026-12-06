module top;
int arr[4];
int s;
task t(); int i; foreach (arr[i]) s = s + i; endtask
initial t();
endmodule
