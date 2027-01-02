module top(input n, input [7:0] i, output [23:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  for (genvar k = 0; k < 3; k++) begin : g
    assign o[k*8 +: 8] = 1'b0 ? i : f(n, i);
  end
endmodule
