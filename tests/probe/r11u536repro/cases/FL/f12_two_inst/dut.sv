module m #(parameter int W = 4)(input logic [W-1:0] a, output logic [W-1:0] y);
  function automatic logic [W-1:0] f(logic [W-1:0] x);
    localparam int A = W + 1;
    logic [W-1:0] t;
    t = x;
    return t + A;
  endfunction
  assign y = f(a);
endmodule
module top(input logic [7:0] a, output logic [7:0] y, output logic [3:0] z);
  m #(8) u1(a, y);
  m u2(a[3:0], z);
endmodule
