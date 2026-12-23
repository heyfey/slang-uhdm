// same function feeding a localparam and a cont_assign
module top(output wire [3:0] out, output wire [3:0] o2);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 0;
      st[1] = 0;
      st[1][2] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  localparam [3:0] P = f(2'd1);
  assign out = f(2'd1);
  assign o2 = P;
endmodule
