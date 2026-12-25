`define D arg_sink u_d (.po(po));
module top(output logic po);
`D
endmodule
module arg_sink(output logic po);
  assign po = 1'b1;
endmodule
