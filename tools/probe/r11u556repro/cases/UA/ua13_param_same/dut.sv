// the module's localparam has the $unit variable's name
int label = 5;
module top;
  localparam int label = 3;
  initial $display(label);
endmodule
