module dut #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] o);
  function [W-1:0] f(input [W-1:0] x);
    logic [W-1:0] t;
    t = 1;
    f = 0;
    f = t | x;
  endfunction
  assign o = f(a);
endmodule
