// A select-of-select write with a variable index, read back at a row the
// last write did not touch: slang's value and a whole-variable store differ.
module top(output wire [3:0] out);
  function [3:0] f(input [1:0] a);
    reg [3:0] st[4];
    integer i;
    begin
      for (i = 0; i < 4; i = i + 1) begin
        st[i] = 4'b0;
        st[i][3-i] = 1'b1;
      end
      f = st[1];
    end
  endfunction
  assign out = f(2'd1);
endmodule
