// Element writes, then a select-of-select write with literal indices: the
// whole array becomes the written bit; both reads see it.
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 4'd3;
      st[1] = 4'd5;
      st[0][1] = 1'b0;
      f = st[0] | st[1];
    end
  endfunction
  assign out = f(2'd1);
endmodule
