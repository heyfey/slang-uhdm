package p;
  typedef struct packed { logic [3:0] a; logic b; } u_t;
endpackage
module m #(parameter type T = logic [4:0]) (input logic [4:0] v, output logic [4:0] o);
  wire T w;
  assign w = v;
  assign o = w;
endmodule
module t(input logic [4:0] v, output logic [4:0] o);
  m #(.T(p::u_t)) u(.v(v), .o(o));
endmodule
