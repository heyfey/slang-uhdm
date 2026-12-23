// two formals, actual order
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a, input [3:0] b);
    reg [3:0] st[2];
    begin
      st[0] = b;
      st[1] = 0;
      st[0][1] = 1'b1;
      f = st[0] | b;
    end
  endfunction
  assign out = f(2'd1, 4'd8);
endmodule
