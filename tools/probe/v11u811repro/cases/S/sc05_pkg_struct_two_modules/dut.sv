package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; } s_t;
  localparam s_t D = '{a: 8'hA5, b: 4'h3};
endpackage
module m1(output logic [7:0] o);
  localparam p::s_t T [3] = '{default: p::D};
  assign o = 8'h0;
endmodule
module m2(output logic [7:0] o);
  localparam p::s_t U [2] = '{default: p::D};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  m1 a(.o(o1));
  m2 b(.o(o2));
endmodule
