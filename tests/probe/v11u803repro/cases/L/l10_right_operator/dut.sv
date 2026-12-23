`define ADD(A) A``+b
module top(output logic [3:0] y);
  logic [3:0] a, b;
  assign a = 4'h5;
  assign b = 4'h3;
  assign y = `ADD(a);
endmodule
