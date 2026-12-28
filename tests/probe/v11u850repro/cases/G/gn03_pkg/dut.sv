package pk;
  class D #(type T);
    static function int two();
      return 2;
    endfunction
  endclass
endpackage
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
