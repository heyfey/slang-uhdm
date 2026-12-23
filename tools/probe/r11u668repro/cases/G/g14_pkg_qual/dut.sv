package pk;
  parameter logic [3:0] K = 4'b1010;
endpackage
module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top (output logic y);
  sub u (.a(pk::K[1:0]), .y(y));
endmodule
