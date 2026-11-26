module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] g2(input [3:0] x, input [3:0] y); g2 = x ^ y; endfunction
  assign o = g2(flip(inp), flip(a ^ b));
endmodule
