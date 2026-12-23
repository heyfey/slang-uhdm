module top(output logic [5:0] o);
  typedef enum bit [2:0] {RA, RB, RC} k_e;
  typedef struct packed { logic [1:0] x; k_e m; } w_t;
  localparam w_t WV = '{x: 2'd1, m: RB};
  assign o = WV;
endmodule
