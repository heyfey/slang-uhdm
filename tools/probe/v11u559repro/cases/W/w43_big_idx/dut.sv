// rhs -1, read row 35 of the whole
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[40];
    integer i;
    begin
      st[0] = 0;
      st[35][1] = -1;
      f = st[35] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
