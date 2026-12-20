package pk;
  parameter logic [63:0] K = 64'hf000_0000_0000_0001;
endpackage
module m import pk::*; #(
  parameter logic [63:0] P = K
) (output logic [127:0] o);
  assign o = '0;
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule
