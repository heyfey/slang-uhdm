// integer element, clobber then read row 0 (k < rhs width)
module top(output wire [31:0] out);
  function [31:0] f(input [1:0] a);
    integer st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[0][1] = 1'b1;
      f = st[0] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
