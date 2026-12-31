package pk;
  localparam P = "ab";
endpackage
module top(output [15:0] o);
  assign o = pk::P;
endmodule
