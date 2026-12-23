// 65-bit element (abstain)
module top(output wire [64:0] out);
  function [64:0] f(input [1:0] a);
    logic [64:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      st[1][64] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
