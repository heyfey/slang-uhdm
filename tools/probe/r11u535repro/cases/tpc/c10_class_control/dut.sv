class C #(type T = logic [7:0]);
  static function T f(logic [31:0] v);
    return T'(v);
  endfunction
endclass
module dut(input logic [31:0] a, output logic [7:0] y);
  assign y = C#()::f(a);
endmodule
