class C #(parameter type T = logic [3:0]);
  static function T f(logic [31:0] v); return v; endfunction
endclass
module dut(input logic [31:0] a, output logic [3:0] y0);
  assign y0 = C#()::f(a);
endmodule
