module sub(input [7:0] a, output [7:0] y);
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = f(1) ^ a;
endmodule
module dut(input [7:0] a, output [7:0] y1, y2);
  sub u1(.a(a), .y(y1));
  sub u2(.a(a), .y(y2));
endmodule
