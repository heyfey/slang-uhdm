module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; } s_t;
  localparam s_t D = '{a: 8'hA5};
  localparam s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
