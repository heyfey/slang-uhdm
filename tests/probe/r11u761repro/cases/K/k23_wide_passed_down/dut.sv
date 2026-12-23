package pk;
  parameter logic [127:0] K = 128'h14e8cecae3040d5e12286bb3cc113298;
endpackage
module c #(parameter logic [127:0] Q = '0) (output logic [127:0] o);
  assign o = '0;
endmodule
module m import pk::*; #(
  parameter logic [127:0] P = K
) (output logic [127:0] o);
  c #(.Q(P)) uc(.o(o));
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule
