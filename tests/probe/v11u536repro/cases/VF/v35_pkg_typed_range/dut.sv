package pk;
  parameter int W = 6;
  function automatic logic [W-1:0] g(logic [W-1:0] x);
    localparam logic [W-1:0] M = '1;
    localparam int K = 1;
    return (x == M) ? '0 : x + K;
  endfunction
endpackage
module top(input logic [5:0] a, output logic [5:0] y);
  assign y = pk::g(a);
endmodule
