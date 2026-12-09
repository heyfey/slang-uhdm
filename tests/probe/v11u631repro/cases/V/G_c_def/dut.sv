module c #(parameter real Q = 0.25)(input logic i, output logic o);
  assign o = Q || i;
endmodule
module dut(input logic i, input logic j, output logic o, output logic o2);
  c u0(.i(i), .o(o));
endmodule
