module top(output logic [8:0] o);
  enum logic [7:0] {H1 = 8'hF0, H2} hv;
  assign hv = H1;
  assign o = H2 + 1;
endmodule
