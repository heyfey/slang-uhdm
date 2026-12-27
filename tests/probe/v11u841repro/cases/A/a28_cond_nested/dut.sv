module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter W = 3;
  sub u(.a(x & (W > 2 ? 8'd1 : 8'd2)), .y(y));
endmodule
