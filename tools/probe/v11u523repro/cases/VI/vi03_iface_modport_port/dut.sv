typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface m_if;
  s3_t [1:0] x;
  modport src(output x);
  modport dst(input x);
endinterface
module prod(m_if.src p, input logic [2:0] d);
  assign p.x = {d, ~d};
endmodule
module cons(m_if.dst p, output logic [5:0] o);
  assign o = p.x;
endmodule
module top(input logic [2:0] d, output logic [5:0] o);
  m_if f();
  prod u0(.p(f), .d(d));
  cons u1(.p(f), .o(o));
endmodule
