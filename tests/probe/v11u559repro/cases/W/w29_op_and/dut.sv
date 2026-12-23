// return op &, whole read bit 0
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    integer i;
    begin
      st[0] = 4'd3;
      st[1] = 4'd5;
      st[0][2] = 1'b1;
      f = st[0] & 4'hf;
    end
  endfunction
  assign out = f(2'd1);
endmodule
