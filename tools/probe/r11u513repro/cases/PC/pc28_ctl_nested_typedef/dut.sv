class reg_t #(type T = int);
  static function T create(); T t; return t; endfunction
endclass
class R #(parameter int W = 8);
  typedef reg_t#(int) type_id;
  static function int create(); return W; endfunction
endclass
module top(output int r);
  R#(4) h;
  initial r = 0;
endmodule
