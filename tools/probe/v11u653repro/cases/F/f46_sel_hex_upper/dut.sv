module top(output logic [7:0] w);
  typedef enum logic [7:0] {HA = 8'HAb, HB = 8'H01} h_t;
  assign w[7:0] = HA;
endmodule
