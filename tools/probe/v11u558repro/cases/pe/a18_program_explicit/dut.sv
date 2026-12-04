program prg(.a(b), .y(o[1:0]));
  input b;
  output [3:0] o;
endprogram
module top(input logic x, output logic [1:0] y);
  prg p0(.a(x), .y(y));
endmodule
