// An element write after a select-of-select write starts a second entry; a
// read still sees the first (the whole constant).
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 4'd1;
      st[1][0] = 1'b1;
      st[1] = 4'd6;
      f = st[1] + 4'd0;
    end
  endfunction
  assign out = f(2'd1);
endmodule
