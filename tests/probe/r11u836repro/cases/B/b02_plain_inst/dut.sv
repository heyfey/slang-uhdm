`define D arg_sink u_d
module top(output logic po);
arg_sink u_d (.po(po));
endmodule
module arg_sink(output logic po);
  assign po = 1'b1;
endmodule
