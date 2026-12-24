package pk;
  parameter int P = 'b1;
endpackage
module a;
  import pk::*;
endmodule
module top;
  import pk::*;
  a u();
endmodule
