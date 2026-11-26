module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f2(input [1:0] x); f2 = x + 2'd1; endfunction
  assign o = e >= f2(sel[0 +: 2]);
endmodule
