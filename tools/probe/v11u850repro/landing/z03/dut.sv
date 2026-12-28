class C #(type T, parameter int N = 2);
  static function int size();
    return N;
  endfunction
endclass
class D #(type T = int, type U);
  static function int two();
    return 2;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
