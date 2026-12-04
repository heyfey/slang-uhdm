// 64-bit element
module top(output wire [63:0] out);
  function [63:0] f(input [1:0] a);
    logic [63:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      st[1][63] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
