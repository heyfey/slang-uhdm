virtual class Cls #(parameter type T);
  static function func(input n);
    return 0;
  endfunction
endclass
module test(output bit a);
  assign a = Cls#(bit)::func(0);
endmodule
