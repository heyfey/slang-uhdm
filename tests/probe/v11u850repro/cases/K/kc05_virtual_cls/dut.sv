virtual class V;
  static function int f(int k);
    return k + 1;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = V::f(1);
endmodule
