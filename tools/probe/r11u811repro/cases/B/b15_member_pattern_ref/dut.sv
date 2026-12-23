module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t DEF = '{a: 8'hA5, b: 4'h3};
  localparam s_t X = '{a: DEF.a, b: 4'h1};
  assign o = DEF.a;
endmodule
