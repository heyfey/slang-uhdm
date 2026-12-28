class D #(type U, type T = logic [3:0]);
  static function int two();
    return 2;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
