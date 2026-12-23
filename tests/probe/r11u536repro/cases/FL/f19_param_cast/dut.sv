module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int W = 3;
    logic [W-1:0] u;
    u = W'(0);
    u = u + W'(1);
    return x + 4'(u);
  endfunction
  assign y = f(a);
endmodule
