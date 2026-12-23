module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 8'hA5, b: 4'h3};
  s_t w [3];
  assign w = '{default: DEF};
  assign o = w[0].a;
endmodule
