module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: a[0], default: a[1]};
endmodule
module dut(input logic [7:0] a, output logic [7:0] y1, y2);
  sub u1(.a(a), .y(y1));
  sub u2(.a(a), .y(y2));
endmodule
