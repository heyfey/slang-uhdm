// shortint element, clobber then read row 0 (k < rhs width)
module top(output wire [15:0] out);
  function [15:0] f(input [1:0] a);
    shortint st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[0][1] = 1'b1;
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
