class C;
  static function int f(logic [7:0] address);
    return 1'b1;
  endfunction
endclass
module dut(input logic [7:0] a, output logic [31:0] o);
  assign o = C::f(a);
endmodule
