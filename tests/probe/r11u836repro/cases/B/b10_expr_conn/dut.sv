`define D arg_sink u_d (.po(po), .pi(~pi & 1'b1));
module top(output logic po, input logic pi);
`D
endmodule
module arg_sink(output logic po, input logic pi);
  assign po = pi;
endmodule
