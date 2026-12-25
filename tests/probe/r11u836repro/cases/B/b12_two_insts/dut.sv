`define D arg_sink u_a (.po(pa)), u_b (.po(pb));
module top(output logic pa, output logic pb);
`D
endmodule
module arg_sink(output logic po);
  assign po = 1'b1;
endmodule
