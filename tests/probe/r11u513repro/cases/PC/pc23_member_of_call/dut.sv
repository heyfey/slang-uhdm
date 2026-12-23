typedef struct { int s; } st_t;
class C;
  localparam int K = 3;
  static function st_t mk(); st_t x; x.s = K; return x; endfunction
endclass
module top(output int r);
  initial r = C::mk().s;
endmodule
