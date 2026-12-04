// Element writes only (no select-of-select): st[i] = i + 1, read st[2].
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[4];
    integer i;
    begin
      for (i = 0; i < 4; i = i + 1)
        st[i] = i + 1;
      f = st[2] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
