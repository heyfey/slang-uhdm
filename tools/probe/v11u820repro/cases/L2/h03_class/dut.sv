class C;
  static function integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
endclass
module top (output logic [31:0] o);
  assign o = C::f(1);
endmodule
