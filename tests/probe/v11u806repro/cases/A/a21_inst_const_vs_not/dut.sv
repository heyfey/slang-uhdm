module sub #(parameter bit C = 0)(input logic [7:0] a, output logic [7:0] y);
  assign y = '{7: C ? 1'b1 : a[0], default: 1'b0};
endmodule
module dut(input logic [7:0] a, output logic [7:0] y0, y1);
  sub #(.C(0)) u0(a, y0);
  sub #(.C(1)) u1(a, y1);
endmodule
