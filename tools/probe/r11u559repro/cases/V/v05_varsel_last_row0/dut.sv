// The last select-of-select write is to row 0 bit 2; the read is row 0.
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[2];
    begin
      st[0] = 4'b0;
      st[1] = 4'b0;
      st[0][2] = 1'b1;
      f = st[0];
    end
  endfunction
  assign out = f(2'd1);
endmodule
