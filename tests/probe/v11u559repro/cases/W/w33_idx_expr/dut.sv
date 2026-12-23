// indices expressions of a formal
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      st[a-1][a+1] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
