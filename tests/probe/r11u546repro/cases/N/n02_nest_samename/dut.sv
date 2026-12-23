module dut(input wire [3:0] inp, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  assign o = flip(flip(inp));
endmodule
