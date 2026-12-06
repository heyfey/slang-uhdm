interface ifc;
int arr[4];
int s;
task t(int x); foreach (arr[i]) s = s + i + x; endtask
endinterface
module top;
ifc u();
endmodule
