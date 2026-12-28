// § genClsNoDefTypeParam850: a class whose type parameter has no default is listed, the type_parameter without typespec
class C #(parameter type T);
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
endmodule
