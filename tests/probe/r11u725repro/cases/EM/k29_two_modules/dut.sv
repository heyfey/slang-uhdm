package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  typedef struct packed { logic [3:0] c; logic [11:0] a; } t_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
  parameter t_t DD [2] = '{'{c: 4'h5, a: 12'h6}, '{c: 4'h7, a: 12'h8}};
endpackage
module ma #(parameter p::s_t X [2] = p::CC) (output [7:0] o);
  assign o = X[0].a;
endmodule
module mb #(parameter p::t_t X [2] = p::DD) (output [11:0] o);
  assign o = X[1].a;
endmodule
module dut (output [7:0] o1, output [11:0] o2);
  ma u1 (.o(o1));
  mb u2 (.o(o2));
endmodule
