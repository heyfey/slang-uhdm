// element write of a formal wider than the element
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a, input [7:0] b);
    reg [3:0] st[2]; reg [3:0] u[2];
    begin
      u[0] = 0;
      u[1][0] = 1'b1;
      st[0] = b;
      f = st[0] + 8'd0;
    end
  endfunction
  assign out = f(2'd1, 8'hF3);
endmodule
