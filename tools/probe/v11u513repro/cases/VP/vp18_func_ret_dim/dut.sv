class K;
  static function int f(int a); return a; endfunction
endclass
module top(output logic [3:0] r);
  function automatic logic [K::f(3):0] g(); return '1; endfunction
  initial r = g();
endmodule
