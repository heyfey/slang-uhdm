module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  wire [7:0] w;
  assign w = e << f(sel);
  assign o = w[0];
endmodule
