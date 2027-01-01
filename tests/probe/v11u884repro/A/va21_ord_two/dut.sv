module sub (input logic x, input logic y);
endmodule
module top #(parameter P = 1) (input logic a, output logic o);
  wire w;
  sub u [2] (1'b1, a);
endmodule
