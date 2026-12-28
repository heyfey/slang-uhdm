class D #(type T = int, type U);
  static function int two();
    T v;
    return 2;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
