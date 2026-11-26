module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] flip(input [3:0] inp); flip = ~inp; endfunction
  function automatic [3:0] f2(input [3:0] x); f2 = x + 4'd1; endfunction
  function automatic [3:0] f3(input [3:0] y); f3 = y - 4'd1; endfunction
  assign o = f3(f2(flip(inp)));
endmodule
