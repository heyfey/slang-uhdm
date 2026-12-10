module top(output logic [7:0] bus);
  typedef enum logic [3:0] {Z0 = 'h3, Z1} z_t;
  assign bus[3:0] = Z1;
  assign bus[7:4] = Z0;
endmodule
