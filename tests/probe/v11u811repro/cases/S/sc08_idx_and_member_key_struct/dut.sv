module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: 4'h3};
  localparam s_t T [2] = '{0: D, 1: '{a: 8'h1, b: 4'h2}};
  assign o = 8'h0;
endmodule
