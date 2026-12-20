package pk;
  parameter logic [7:0] K = 8'h5a;
endpackage
module m import pk::*; #(
  parameter logic [7:0] P = K
) (output logic [127:0] o);
  assign o = '0;
endmodule
module top(output logic [127:0] o);
  m u(.o(o));
endmodule
