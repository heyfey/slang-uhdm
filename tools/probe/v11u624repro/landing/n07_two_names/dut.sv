module top(output logic [4:0] o);
  typedef enum logic [1:0] {RA, RB} k_e;
  typedef struct packed { logic [1:0] x; k_e m; logic y; } w_t;
  localparam w_t WV = '{x: 2'd1, m: RB, y: 1'b0};
  assign o = WV;
endmodule
