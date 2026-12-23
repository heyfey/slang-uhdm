module top(output logic [4:0] o);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { k_e m; logic [1:0] x; logic y; } w_t;
  localparam w_t WV = '{m: RB, x: 2'd1, y: 1'b0};
  assign o = WV;
endmodule
