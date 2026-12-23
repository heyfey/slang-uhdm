// rhs -1, read row 40
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[48];
    begin
      st[0] = 0;
      st[40][1] = -1;
      f = st[40] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
