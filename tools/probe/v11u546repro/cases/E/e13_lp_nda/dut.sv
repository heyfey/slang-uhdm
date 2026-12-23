module dut(input wire [3:0] a, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] g2(input [3:0] x, input [3:0] y); g2 = x ^ y; endfunction
  localparam [3:0] P = 4'd6;
  wire [3:0] w = flip(flip(P));
  assign o = w;
endmodule
