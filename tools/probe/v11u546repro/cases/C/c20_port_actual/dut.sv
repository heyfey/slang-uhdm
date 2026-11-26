module child(input i); endmodule
module dut(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + 3'd1; endfunction
  child c(.i(e >= f(sel)));
  assign o = 1'b0;
endmodule
