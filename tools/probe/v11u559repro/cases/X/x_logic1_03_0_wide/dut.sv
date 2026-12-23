// logic [1:0][3:0] element, 8-bit rhs, read row 2
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    logic [1:0][3:0] st[4];
    begin
      st[0] = 0;
      st[3][1] = 8'hA5;
      f = st[2] | a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
