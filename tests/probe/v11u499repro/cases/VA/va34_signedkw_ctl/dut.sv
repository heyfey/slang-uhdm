module sub #(parameter signed P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o);
  sub #(.P(8'h12)) u(o);
endmodule
