module sub(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: a[0], default: a[1]};
endmodule
module dut(input logic [7:0] a, b, output logic [7:0] y0, y1);
  sub u0(a, y0);
  sub u1(b & a, y1);
endmodule
