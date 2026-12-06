module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] gd(input [3:0] x, input [3:0] y = 4'd5); gd = x ^ y; endfunction
  assign o = gd(flip(4'd3));
endmodule
