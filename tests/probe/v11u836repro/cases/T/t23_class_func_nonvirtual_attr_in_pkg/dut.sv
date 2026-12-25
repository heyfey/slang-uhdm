package pk;
  class C;
    (* k = "v" *) static function int f();
      return 1;
    endfunction
  endclass
endpackage
module top;
  initial $display(pk::C::f());
endmodule
