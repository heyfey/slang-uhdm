// § genClsNoDefTypeParam850 abstention: a typedef of the default-less type parameter
class C #(parameter type T);
  typedef T tt;
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
  always_comb a = C#(bit)::func(0);
endmodule
