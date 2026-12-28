// § genClsNoDefTypeParam850: the same with a specialization called in a process
class C #(parameter type T);
  static function func(input num);
    return 0;
  endfunction
endclass
module top(output bit a);
  always_comb a = C#(bit)::func(0);
endmodule
