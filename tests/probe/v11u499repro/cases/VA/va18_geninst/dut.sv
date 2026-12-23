module sub #(parameter P = 1) (output logic [15:0] o);
  localparam Q = P;
  assign o = Q;
endmodule
module top (output logic [15:0] o);
  if (1) begin : g
    sub #(.P(7'h5)) u(o);
  end
endmodule
