package pk;
  parameter logic [64:0] K = 65'h1_0000_0000_0000_0001;
endpackage
module m import pk::*; #(
  parameter logic [64:0] P = K
) (output logic [127:0] o);
  assign o = '0;
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule
