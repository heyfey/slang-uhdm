package pk;
  parameter int W = 6;
endpackage
package pq;
  import pk::W;
  class C;
    localparam A = $bits(logic [W-1:0]);
  endclass
endpackage
module test;
endmodule
