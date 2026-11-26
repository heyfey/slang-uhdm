module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  function automatic [2:0] g(input [2:0] x, input [2:0] y); g = x + y; endfunction
  assign o = e >= g(sel, 3'd1);
endmodule
