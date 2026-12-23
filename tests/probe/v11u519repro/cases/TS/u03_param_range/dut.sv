module dut #(parameter W = 8) (input logic [W-1:0] x, output logic [W-1:0] id);
  function [W-1:0] f;
    input signed [W-1:0] a;
    f = a >>> 1;
  endfunction
  always_comb id = f(x);
endmodule
