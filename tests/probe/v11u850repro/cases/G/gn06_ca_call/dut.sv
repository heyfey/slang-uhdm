class D #(type T);
  static function int two(int x);
    return x + 2;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = D#(bit)::two(1);
endmodule
