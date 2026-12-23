// a task formal of the same name; the module also reads the $unit variable
int label = 5;
module top;
  task automatic t(input int label); $display(label); endtask
  initial begin t(1); $display(label); end
endmodule
