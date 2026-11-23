class K;
  static function int f(int a); return a; endfunction
endclass
module top(input int x, output logic y);
  assign y = x inside {[K::f(1):K::f(3)]};
endmodule
