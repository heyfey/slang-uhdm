// § genClsNoDefTypeParam850 pair of g01: with a default the class is the default specialization (equal before the law)
class C #(parameter type T = int);
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
endmodule
