package p;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module dut (output logic [2:0] o);
  typedef struct packed { logic x; p::e_t m; } s_t;
  localparam s_t D = '{x: 1'b1, m: p::A};
  s_t arr [2];
  always_comb arr = '{default: D};
  assign o = arr[0];
endmodule
