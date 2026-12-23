module dut(input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] g(input [3:0] x, input [3:0] y); g = x ^ y; endfunction
  assign o = g(flip(a), b);
endmodule
