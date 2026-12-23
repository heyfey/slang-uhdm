module top(output logic [2:0] o);
  typedef logic [2:0] w_t;
  typedef struct packed {
    w_t a;
    logic b;
  } s_t;
  localparam s_t P = '{a: 3'd6, b: 1'b0};
  assign o = P.a;
endmodule
