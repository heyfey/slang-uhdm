package pk;
  parameter int W = 4;
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] m [W-1:0];
    m[0] = x;
    return m[0];
  endfunction
endpackage
module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  localparam logic [-1:-N] P = '1;
  function automatic logic [7:0] g(input logic [7:0] x);
    logic [7:0] m [N-1:0];
    m[0] = pk::f(x);
    return m[0];
  endfunction
  assign y = g(a) + P;
endmodule
