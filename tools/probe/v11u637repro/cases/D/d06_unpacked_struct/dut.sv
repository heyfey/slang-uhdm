module leaf #(parameter type T = logic) (input T i, output logic [1:0] o);
  assign o = i.b;
endmodule
module dut (input logic [1:0] i, output logic [1:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct { n_t a; logic [1:0] b; } s_t;
  s_t v;
  assign v.a = i;
  assign v.b = i;
  leaf #(.T(s_t)) u (.i(v), .o(o));
endmodule
