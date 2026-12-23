module dut(input wire [3:0] inp, input wire [3:0] a, input wire [3:0] b, output wire [3:0] o);
  function automatic [3:0] fx(input [3:0] x); fx = ~x; endfunction
  function automatic [3:0] g3(input [3:0] inp, input [3:0] y); g3 = inp ^ y; endfunction
  assign o = g3(fx(inp), a);
endmodule
