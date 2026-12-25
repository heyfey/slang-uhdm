class Cls #(parameter type T = bit);
  static function int func(input int n);
    return n;
  endfunction
endclass
module test(output int a);
  assign a = Cls#(bit)::func(0);
endmodule
