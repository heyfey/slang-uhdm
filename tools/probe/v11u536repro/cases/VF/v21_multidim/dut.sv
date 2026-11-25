module top #(parameter int W = 4)(input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x);
    localparam logic [1:0][W-1:0] M = '1;
    logic [7:0] r;
    r = x ^ M;
    return r;
  endfunction
  assign y = f(a);
endmodule
