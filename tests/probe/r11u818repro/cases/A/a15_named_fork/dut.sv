package pk;
int g;
task automatic t(); int arr[4]; fork : fk int i; foreach (arr[i]) g = g + i; join endtask
endpackage
module top; initial pk::t(); endmodule
