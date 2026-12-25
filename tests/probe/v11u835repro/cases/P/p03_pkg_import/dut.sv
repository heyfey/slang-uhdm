package pk;
  logic [9:4] arr;
endpackage
module top(output logic [31:0] q);
  import pk::*;
  assign q = $left(arr);
endmodule
