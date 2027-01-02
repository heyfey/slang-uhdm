package pk;
  parameter A = 1;
  parameter time B = 2;
endpackage
module t;
  import pk::*;
  reg [63:0] x = A + B;
endmodule
