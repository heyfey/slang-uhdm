// packed 2-D logic element, sel of sel writes a nibble
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    logic [1:0][3:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      st[1][1] = 4'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
