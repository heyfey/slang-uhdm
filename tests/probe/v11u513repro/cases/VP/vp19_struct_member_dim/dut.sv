class K;
  static function int f(int a); return a; endfunction
endclass
module top(output logic [3:0] r);
  typedef struct packed { logic [K::f(3):0] a; } s_t;
  s_t v;
  initial begin v.a = '1; r = v.a; end
endmodule
