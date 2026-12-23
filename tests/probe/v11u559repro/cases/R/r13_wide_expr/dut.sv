// rhs a + 1 overflowing its self width (a = 3), read row 1
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[0][1] = a + 2'd1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd3);
endmodule
