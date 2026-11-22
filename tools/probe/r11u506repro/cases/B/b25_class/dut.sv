// r11u506 B/b25: size cast by a class parameter in a class method
class C #(parameter int W = 8);
  static function logic [15:0] f(logic [15:0] x);
    return W'(x);
  endfunction
endclass
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = C#()::f(a);
endmodule
