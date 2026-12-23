module dut(output logic [7:0] o);
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  typedef struct packed { s_t s; logic [3:0] c; } o_t;
  localparam s_t DEF = '{a: 8'hA5, b: 4'h3};
  localparam o_t Y = '{s: DEF, c: 4'h1};
  assign o = DEF.a;
endmodule
