// 8-bit element, write row 3 read row 0
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    logic [7:0] st[4];
    integer i;
    begin
      st[0] = 8'd3;
      st[3][7] = 1'b1;
      f = st[0] | a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
