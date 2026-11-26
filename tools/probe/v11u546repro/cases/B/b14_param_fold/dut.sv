module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  localparam [3:0] L = flip(flip(4'd3));
  assign o = L ^ a;
endmodule
