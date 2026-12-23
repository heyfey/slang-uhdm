// write in an else arm
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      if (a[1]) st[1][3] = 1'b1; else st[0][0] = 1'b1;
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
