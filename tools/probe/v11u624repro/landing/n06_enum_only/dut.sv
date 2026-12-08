module top(output logic [1:0] o);
  typedef enum logic [1:0] {RA, RB, RC} k_e;
  typedef struct packed { k_e m; } w_t;
  localparam w_t WV = '{m: RB};
  assign o = WV;
endmodule
