class B;
  static function int f(int k);
    return k + 1;
  endfunction
endclass
class D extends B;
endclass
module top (output logic [7:0] y);
  assign y = D::f(1);
endmodule
