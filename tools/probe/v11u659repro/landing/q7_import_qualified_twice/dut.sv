package pk;
  localparam K = 8'(24);
endpackage
module top(output logic o);
  import pk::*;
  logic [7:0] x, y;
  assign x = pk::K;
  assign y = pk::K;
  assign o = x[0] ^ y[1];
endmodule
