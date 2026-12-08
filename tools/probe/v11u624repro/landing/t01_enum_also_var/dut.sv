module top(input logic c, output logic [4:0] o, output logic [1:0] p);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { logic [1:0] x; k_e m; logic y; } w_t;
  localparam w_t WV = '{x: 2'd1, m: RB, y: 1'b0};
  k_e st;
  assign st = c ? RA : RC;
  assign p = st;
  assign o = WV;
endmodule
