module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] h(input [3:0] inp); h = flip(flip(inp)); endfunction
  assign o = h(a);
endmodule
