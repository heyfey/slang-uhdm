module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: 4'h3};
  localparam logic [7:0] U [2] = '{default: D.a};
  localparam s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
