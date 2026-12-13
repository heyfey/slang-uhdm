class C;
  static function int f(input int n);
    return 32'd3;
  endfunction
endclass
module dut (output logic [31:0] s);
  parameter int P = C::f(1);
  assign s = P;
endmodule
