module top (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  localparam s_t D = '0;
  s_t arr [2];
  assign arr = '{default: D};
  assign o = arr[0];
endmodule
