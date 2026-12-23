// rhs an ascending vector formal, read row 0
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a, input [0:7] b);
    reg [3:0] st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[0][1] = b;
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd1, 8'd6);
endmodule
