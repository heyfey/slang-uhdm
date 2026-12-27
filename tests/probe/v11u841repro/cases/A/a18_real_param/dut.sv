module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = a;
endmodule

module top(input logic [7:0] x, output logic [7:0] y);
  parameter real R = 1.5;
  sub u(.a(R * 2), .y(y));
endmodule
