module top(output logic [4:0] o, output logic [4:0] o2);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { logic [1:0] x; k_e m; logic y; } w_t;
  localparam w_t WV = '{x: 2'd1, m: RB, y: 1'b0};
  localparam w_t WX = '{x: 2'd2, m: RC, y: 1'b1};
  assign o = WV;
  assign o2 = WX;
endmodule
