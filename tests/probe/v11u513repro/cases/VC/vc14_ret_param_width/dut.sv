class R #(parameter int W = 8);
  static function logic [W-1:0] f(int a); return a; endfunction
endclass
module top(output logic [3:0] r);
  initial r = R#(4)::f(9);
endmodule
