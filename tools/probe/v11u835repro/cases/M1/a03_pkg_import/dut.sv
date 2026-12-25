package pk;
  parameter int P = 4'b1010;
endpackage
import pk::*;
module top(output logic [31:0] o);
  assign o = P;
endmodule
