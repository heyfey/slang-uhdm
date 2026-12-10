package pk;
  localparam K = 8'(24);
endpackage
module top(output logic o);
  import pk::*;
  logic [7:0] x;
  assign x = pk::K;
  assign o = x[0];
endmodule
