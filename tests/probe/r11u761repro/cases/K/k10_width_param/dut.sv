package pk;
  parameter int W = 8;
  parameter logic [W-1:0] K = 8'h5a;
endpackage
module m import pk::*; #(
  parameter logic [W-1:0] P = K
) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o);
  m u(.o(o));
endmodule
