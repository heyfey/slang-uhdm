// element write after clobber then both read
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    integer i;
    begin
      st[0] = 4'd1;
      st[1] = 4'd2;
      st[0][3] = 1'b1;
      st[1] = 4'd4;
      f = st[0] ^ st[1];
    end
  endfunction
  assign out = f(2'd1);
endmodule
