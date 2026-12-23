module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: 4'h3};
  typedef struct packed { s_t x; logic [3:0] c; } w_t;
  localparam s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
