class R #(type T = int);
  localparam int L = 2;
  static function int f(int a); T t = a; return t + L; endfunction
endclass
module top(output int r);
  initial r = R#(byte)::f(1);
endmodule
