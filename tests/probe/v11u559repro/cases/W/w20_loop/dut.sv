// writes in a loop
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[4];
    integer i;
    begin
      for (i = 0; i < 4; i = i + 1) st[i] = 0;
      for (i = 0; i < 4; i = i + 1) st[i][3-i] = 1'b1;
      f = st[2] | a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
