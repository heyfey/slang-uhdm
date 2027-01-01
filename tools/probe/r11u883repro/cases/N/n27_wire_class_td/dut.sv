class C;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } sa_t;
endclass
module t(input logic [5:0] v, output logic [2:0] o);
  wire C::sa_t w;
  assign w = v;
  assign o = w.a;
endmodule
