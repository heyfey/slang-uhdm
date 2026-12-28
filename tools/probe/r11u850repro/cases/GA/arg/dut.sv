// § genClsNoDefTypeParam850 abstention: an argument typed by the default-less type parameter
class C #(parameter type T);
  static function int g(T v); return 0; endfunction
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
  always_comb a = C#(bit)::func(0);
endmodule
