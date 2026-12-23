// rhs unsized 6, read row 0
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[0][1] = 6;
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
