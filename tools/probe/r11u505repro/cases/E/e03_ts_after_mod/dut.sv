`timescale 10ps/1ps
module top;
  parameter P = 5ns;
  child u();
endmodule
module child;
  parameter Q = 5ns;
endmodule
