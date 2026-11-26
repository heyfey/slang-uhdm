module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  logic [3:0] t;
  initial t = flip(flip(inp));
  assign o = t;
endmodule
