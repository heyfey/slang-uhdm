`define D(X) arg_sink u_d (.po(X));
module top(output logic po);
`D(po)
endmodule
module arg_sink(output logic po);
  assign po = 1'b1;
endmodule
