package pk; parameter logic [3:0] P = 4'd6; endpackage
module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] g2(input [3:0] x, input [3:0] y); g2 = x ^ y; endfunction
  assign o = flip(flip(pk::P));
endmodule
