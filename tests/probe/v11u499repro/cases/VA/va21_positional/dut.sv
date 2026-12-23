module sub #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o);
  sub #(8'h12) u(o);
endmodule
