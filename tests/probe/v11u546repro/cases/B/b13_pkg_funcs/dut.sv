package pk;
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
endpackage
module dut(input wire [3:0] inp, output wire [3:0] o);
  assign o = pk::flip(pk::flip(inp));
endmodule
