module dut #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] o);
  function [W-1:0] f(input [W-1:0] x);
    f = 0;
    f = f | x;
  endfunction
  always_comb o = f(a);
endmodule
