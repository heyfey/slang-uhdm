class K;
  static function int f(int a); return a; endfunction
endclass
module top(input logic a, output logic [1:0] y);
  assign y = {K::f(2){a}};
endmodule
