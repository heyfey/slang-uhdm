module top(output logic [15:0] o);
  enum logic [7:0] {H1 = 8'hF0, H2 = 8'h0F} [1:0] hv;
  assign hv[0] = H1;
  assign hv[1] = H2;
  assign o = hv;
endmodule
