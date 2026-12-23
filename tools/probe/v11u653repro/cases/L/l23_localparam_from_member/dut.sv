module top(output logic [7:0] o);
  enum logic [7:0] {H1 = 8'hF0, H2} hv;
  localparam logic [7:0] LP = H2;
  assign hv = H1;
  assign o = LP;
endmodule
