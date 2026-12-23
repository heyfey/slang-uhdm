module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  typedef s_t s2_t;
  localparam s2_t T [3] = '{default: 12'hA53};
  assign o = 8'h0;
endmodule
