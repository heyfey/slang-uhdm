class C;
  static function logic [5:0] f(input int x);
    return x + 1;
  endfunction
  localparam P = 3;
endclass
module dut(output logic [7:0] y);
  localparam P = C::f(3);
  assign y = P;
endmodule
