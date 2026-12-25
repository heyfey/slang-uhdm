package pk;
  logic [9:4] arr;
endpackage
module top(output logic [31:0] q);
  assign q = $left(pk::arr);
endmodule
