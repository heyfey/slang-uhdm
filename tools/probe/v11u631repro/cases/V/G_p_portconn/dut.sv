module c(input logic a, output logic o);
  assign o = a;
endmodule
module dut(input logic i, output logic o);
  localparam real Q = 0.25;
  c u(.a(Q ? 1'b1 : 1'b0), .o(o));
endmodule
