class C #(parameter type T = logic [3:0]);
  static function logic [3:0] pick(T [1:0] v); return v[1]; endfunction
endclass
module dut(input logic [7:0] d, output logic [3:0] y0);
  assign y0 = C#()::pick(d);
endmodule
