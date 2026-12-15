package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  localparam s_t T [3] = '{'{a: 4'd1, b: 4'd2}, '{a: 4'd3, b: 4'd4}, '{a: 4'd5, b: 4'd6}};
  localparam int I [3] = '{7, 8, 9};
  localparam s_t L [3] = '{8'h12, 8'h34, 8'h56};
endpackage
module c import p::*; (input logic [1:0] i, output s_t o);
  localparam s_t M [3] = '{'{a: 4'd1, b: 4'd2}, '{a: 4'd3, b: 4'd4}, '{a: 4'd5, b: 4'd6}};
  assign o = M[i];
endmodule
module dut (input logic [1:0] i, output p::s_t o1, output p::s_t o2);
  c u1 (.i(i), .o(o1));
  c u2 (.i(i), .o(o2));
endmodule
