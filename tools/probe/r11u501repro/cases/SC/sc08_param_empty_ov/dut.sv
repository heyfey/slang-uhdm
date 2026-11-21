class R #(parameter int W = 8);
  static function logic [W-1:0] f(logic [W-1:0] d); return ~d; endfunction
endclass
module top(input logic [7:0] i, output logic [7:0] o);
  assign o = R#()::f(i);
endmodule
