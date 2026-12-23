package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
endpackage
module dut(output logic [7:0] o);
  localparam p::s_t D = '{a: 8'hA5, b: 4'h3};
  localparam p::s_t T [3] = '{default: D};
  assign o = 8'h0;
endmodule
