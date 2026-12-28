class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  typedef C#(4) C4;
  assign y = C4::f(1);
endmodule
