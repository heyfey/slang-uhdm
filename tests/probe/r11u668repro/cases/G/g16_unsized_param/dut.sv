module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter K = 'hA) (output logic y);
  sub u (.a(K[1:0]), .y(y));
endmodule
