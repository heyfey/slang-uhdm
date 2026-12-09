module c #(parameter real Q = 0.25)(input logic i, output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
module dut(input logic i, input logic j, output logic o, output logic o2);
  c #(.Q(0.5)) u0(.i(i), .o(o));
  c #(.Q(1.0)) u1(.i(i), .o(o2));
endmodule
