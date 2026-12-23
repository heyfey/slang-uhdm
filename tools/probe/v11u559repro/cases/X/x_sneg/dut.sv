// rhs -4sd1 read row 5
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[8];
    begin
      st[0] = 0;
      st[5][1] = -4'sd1;
      f = st[5] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
