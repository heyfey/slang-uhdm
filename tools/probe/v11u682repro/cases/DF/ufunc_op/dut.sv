module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  function automatic logic [7:0] f(input logic [7:0] a); return a + 1; endfunction
  assign #(D + 1) wa = f(x);
endmodule
module top(input logic [7:0] x, output wire [7:0] a, b);
  c u1(x, a);
  c u2(x, b);
endmodule
