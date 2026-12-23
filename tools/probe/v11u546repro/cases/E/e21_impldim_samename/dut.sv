module dut(input wire [3:0] a, output wire [3:0] o);
  localparam [3:0] inp = 4'd6;
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] g2(input [3:0] x, input [3:0] y); g2 = x ^ y; endfunction
  assign o = g2(flip(inp), 4'd2);
endmodule
