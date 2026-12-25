`define D arg_sink u_d (po, pi);
module top(output logic po, input logic pi);
`D
endmodule
module arg_sink(output logic po, input logic pi);
  assign po = pi;
endmodule
