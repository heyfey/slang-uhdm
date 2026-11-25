package pk;
  function automatic logic [7:0] g(input logic [7:0] x, input logic [7:0] z);
    localparam logic [7:0] M = 8'h0F;
    logic [7:0] t;
    t = x & M;
    return t | z;
  endfunction
endpackage
module top(input logic [7:0] a, b, output logic [7:0] y);
  import pk::*;
  assign y = g(a, b);
endmodule
