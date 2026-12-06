module top(output logic o);
  typedef enum {EA, EB} e_t;
  localparam bit [1:-EB] P = 3'b101;
  assign o = P[0];
endmodule
