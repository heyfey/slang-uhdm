package pk;
  localparam [15:0] P = "ab";
endpackage
module top(output [15:0] o);
  assign o = pk::P;
endmodule
