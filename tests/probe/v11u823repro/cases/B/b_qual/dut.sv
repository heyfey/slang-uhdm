package pk;
  parameter int W = 6;
  class C;
    localparam A = $bits(logic [pk::W-1:0]);
  endclass
endpackage
module test;
endmodule
