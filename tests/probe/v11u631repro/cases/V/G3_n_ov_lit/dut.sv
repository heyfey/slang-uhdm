module c #(parameter real Q = 0.25)(input logic i, output logic o);
  assign o = !Q;
endmodule
module dut(input logic i, input logic j, output logic o);
  c #(.Q(1.0000001)) u(.i(i), .o(o));
endmodule
