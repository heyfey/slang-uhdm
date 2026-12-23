module sub #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o);
  sub u(o);
  defparam u.P = 8'h12;
endmodule
