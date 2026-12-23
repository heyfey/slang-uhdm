module top(output logic o);
  typedef enum {EA, EB} e_t;
  localparam bit [EB:0] P = 2'b01;
  assign o = P[0];
endmodule
