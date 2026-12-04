// Two select-of-select writes: the second erases the first entry, which is
// the first constant, and the element write between them is the one read.
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[1][0] = 1'b1;
      st[1] = 4'd6;
      st[0][0] = 1'b0;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
