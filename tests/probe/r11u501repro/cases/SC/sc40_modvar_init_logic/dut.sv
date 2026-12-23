class C;
  static function logic [7:0] f(int a); return a; endfunction
endclass
module top(output logic [7:0] r);
  logic [7:0] v = C::f(3);
  assign r = v;
endmodule
