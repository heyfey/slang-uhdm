package pk;
task automatic t(output int i, output int s); int arr[4]; s = 0; i = 0; foreach (arr[i]) s = s + i; endtask
endpackage
module top; int y, z; initial pk::t(y, z); endmodule
