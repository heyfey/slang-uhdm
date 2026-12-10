module top(output logic [7:0] o);
  typedef enum logic [7:0] {H1 = 8'hF0, H2} h_t;
  h_t hv;
  assign hv = H2;
  assign o = hv;
endmodule
