module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [7:0] x, output logic y);
  parameter W = 3;
  sub u(.a(W > 2), .y(y));
endmodule
