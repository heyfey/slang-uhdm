module top #(parameter int W = 4, parameter logic [7:0] N = 8'd3)(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x);
    localparam logic [W*2-1:0] M = '1;
    localparam logic [N-1:0] Q = '0;
    localparam logic [3:0] L = 4'h5;
    logic [7:0] r;
    r = x & M;
    r = r | Q | L;
    return r;
  endfunction
  assign y = f(a);
endmodule
