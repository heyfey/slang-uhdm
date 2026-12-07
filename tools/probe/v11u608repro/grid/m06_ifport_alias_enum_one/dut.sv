interface types;
  typedef enum logic [1:0] { A, B, C } e_t;
endinterface
interface fi (types t);
  typedef t.e_t r_t;
  r_t [1:0] f;
endinterface
module top;
  types t();
  fi u(t);
endmodule
