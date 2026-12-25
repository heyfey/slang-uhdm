`define D(I) arg_sink u_d (.po(po[I]), .pi(pi));
module top(output logic [2:0] po, input logic pi);
  for (genvar i = 0; i < 3; i++) begin : g
    `D(i)
  end
endmodule
module arg_sink(output logic po, input logic pi);
  assign po = pi;
endmodule
