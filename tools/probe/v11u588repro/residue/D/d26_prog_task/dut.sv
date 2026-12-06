program pr;
int arr[4];
int s;
task t(); foreach (arr[i]) s += i; endtask
initial t();
endprogram
module top;
pr p();
endmodule
