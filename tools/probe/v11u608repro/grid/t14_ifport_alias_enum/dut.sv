interface types;
  typedef enum logic [1:0] { A, B, C } e_t;
endinterface
interface fi (types t);
  typedef t.e_t e_t;
  e_t f;
endinterface
module top;
  types t();
  fi u(t);
  fi v(t);
  initial u.f = u.f.first();
endmodule
