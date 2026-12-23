// read row 6 past the rhs width
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[8];
    integer i;
    begin
      st[0] = 0;
      st[6][1] = 4'hf;
      f = st[6] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
