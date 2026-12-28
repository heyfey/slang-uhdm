class D #(type T);
  static function int two();
    return int'(T'(2));
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
