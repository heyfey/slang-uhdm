module top(input s, input n, input [7:0] i, output [7:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  assign o = 1'b0 ? 8'h0 : f(n, i);
endmodule
