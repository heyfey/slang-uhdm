package pk;
  parameter logic [7:0] K = 8'h5a;
endpackage
import pk::*;
module m #(
  parameter logic [7:0] P = K
) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o);
  m u(.o(o));
endmodule
