module top(input s, input n, input [7:0] i, output [7:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  if (1) begin : g
    assign o = s ? i : f(n, i);
  end
endmodule
