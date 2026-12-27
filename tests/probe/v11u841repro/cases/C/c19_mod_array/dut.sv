module cel(input a, output b);
  assign b = a;
endmodule
module top(input [7:0] in, output [7:0] out);
  parameter N = 8;
  cel U[N-1:0] (.a(in), .b(out));
endmodule
