module c #(parameter real Q = 0.25)(input logic i, output logic o);
  assign o = Q ? 1'b1 : 1'b0;
endmodule
module dut(input logic i, input logic j, output logic o);
  c #(.Q(1.0000001 + 0.0)) u(.i(i), .o(o));
endmodule
