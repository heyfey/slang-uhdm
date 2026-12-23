module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  logic [3:0] v;
  assign v = e;
  assign o = v >= f(sel);
endmodule
