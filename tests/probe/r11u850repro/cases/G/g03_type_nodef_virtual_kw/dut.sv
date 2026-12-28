// § genClsNoDefTypeParam850: a virtual class, `type` without `parameter`
virtual class C #(type T);
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
  always_comb a = C#(bit)::func(0);
endmodule
