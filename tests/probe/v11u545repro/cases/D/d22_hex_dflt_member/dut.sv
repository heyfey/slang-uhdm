module top (output logic [15:0] o);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  localparam logic [7:0] D = 8'hC0;
  s_t v;
  always_comb v = '{default: D};
  assign o = v;
endmodule
