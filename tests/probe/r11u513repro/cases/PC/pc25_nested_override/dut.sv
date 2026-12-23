class reg_t #(type T = int);
  static function T create(); T t; return t; endfunction
endclass
class R #(parameter int W = 8);
  typedef reg_t#(int) type_id;
  static function int create(); return W; endfunction
endclass
module top(output int r);
  initial r = R#(4)::type_id::create();
endmodule
