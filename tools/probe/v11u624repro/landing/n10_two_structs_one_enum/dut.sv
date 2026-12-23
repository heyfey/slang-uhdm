module top(output logic [4:0] o, output logic [2:0] o2);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { logic [1:0] x; k_e m; logic y; } w_t;
  typedef struct packed { k_e m; logic z; } v_t;
  localparam w_t WV = '{x: 2'd1, m: RB, y: 1'b0};
  localparam v_t VV = '{m: RC, z: 1'b1};
  assign o = WV;
  assign o2 = VV;
endmodule
