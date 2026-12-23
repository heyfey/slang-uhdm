import "DPI-C" task dt(input int a);
task automatic ut(input int a); $display(a); endtask
module top;
  initial begin dt(1); ut(2); end
endmodule
