module top #(parameter int W = 4)(input logic [W-1:0] a, output logic [W-1:0] y);
  function automatic logic [W-1:0] f(logic [W-1:0] x);
    localparam int A = $clog2(W + 1);
    localparam int B = $clog2(W + 3);
    logic [A-1:0] t;
    t = '0;
    return x + W'(t) + B;
  endfunction
  assign y = f(a);
endmodule
