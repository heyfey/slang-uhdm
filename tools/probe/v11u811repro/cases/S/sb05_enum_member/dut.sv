module dut(output logic [7:0] o);
  typedef enum logic [3:0] {E0, E1} e_t;
  typedef struct packed { logic [7:0] a; e_t b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: E1};
  localparam s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
