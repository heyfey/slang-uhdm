interface types;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endinterface
module m (types t, input logic [15:0] i, output logic [15:0] o);
  typedef t.s_t r_t;
  r_t [1:0] w;
  assign w = i; assign o = w;
endmodule
module top (input logic [15:0] i, output logic [15:0] o);
  types t();
  m u(.t(t), .i(i), .o(o));
endmodule
