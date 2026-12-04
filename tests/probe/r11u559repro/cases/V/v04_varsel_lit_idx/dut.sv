// A select-of-select write with literal indices on an unpacked local.
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 4'b0;
      st[1] = 4'b0;
      st[1][2] = 1'b1;
      f = st[1] ^ a;
    end
  endfunction
  assign out = f(2'd1);
endmodule
