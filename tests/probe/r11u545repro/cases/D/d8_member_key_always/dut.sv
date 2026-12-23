module top (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  localparam logic D = 1'b1;
  s_t v;
  always_comb v = '{a: D, b: 1'b0};
  assign o = v;
endmodule
