module top(input n, input [7:0] i, output [15:0] o);
  function [7:0] f;
    input N;
    input [7:0] D;
    begin
      f = N ? D : {4'h0, D[3:0]};
    end
  endfunction
  if (1) begin : g
    wire [15:0] w = {i, f(n, i)};
    assign o = w;
  end
endmodule
