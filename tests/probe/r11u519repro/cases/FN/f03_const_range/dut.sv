module top (input logic [7:0] a, output logic [7:0] o);
  function [7:0] f;
    input [7:0] x;
    begin
      f = 0;
      f = f | x;
    end
  endfunction
  assign o = f(a);
endmodule
