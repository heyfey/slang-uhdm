`define D(X, Y) \
  arg_sink u_d ( \
    .po (X), \
    .pi (Y) \
  )
module top(output logic po, input logic pi);
  `D(po, pi);
endmodule
module arg_sink(output logic po, input logic pi);
  assign po = pi;
endmodule
