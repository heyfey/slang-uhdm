package pk;
  parameter A = 1;
  parameter time B = 2;
endpackage
module t;
  import pk::*;
  time x = A + B;
endmodule
