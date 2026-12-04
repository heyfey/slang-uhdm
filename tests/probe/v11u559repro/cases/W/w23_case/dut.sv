// write in a case
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    integer i;
    begin
      st[0] = 0;
      st[1] = 0;
      case (a) 2'd1: st[1][3] = 1'b1; default: st[1][0] = 1'b1; endcase
      f = st[1] + a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
