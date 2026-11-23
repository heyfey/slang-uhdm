module top #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] o);
  function [W-1:0] f;
    input [W-1:0] x;
    begin
      f = 0;
      f = f | x;
    end
  endfunction
  assign o = f(a);
endmodule
