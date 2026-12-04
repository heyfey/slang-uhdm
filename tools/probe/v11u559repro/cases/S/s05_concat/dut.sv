// concatenation target
module top(output wire [7:0] out);
  function automatic [7:0] f(input [7:0] a);
    integer i; reg [3:0] x; reg [3:0] y;
    begin
      for (i = 0; i < 2; i = i + 1) {x, y} = a + i;
      f = {y, x};
    end
  endfunction
  assign out = f(8'd5);
endmodule
