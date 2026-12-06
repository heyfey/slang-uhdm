interface ifc;
int arr[4];
int s;
int i;
task t(); foreach (arr[i]) s = s + i; endtask
endinterface
module top;
ifc u();
endmodule
