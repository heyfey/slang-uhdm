package pk;
  parameter int W = 6;
endpackage
import pk::*;
class C;
  localparam A = $bits(logic [W-1:0]);
endclass
module test;
endmodule
