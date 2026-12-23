module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  assign o = (e >= f(sel)) && (e <= f(sel));
endmodule
