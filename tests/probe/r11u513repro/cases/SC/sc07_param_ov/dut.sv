class R #(parameter int W = 8);
  static function logic [W-1:0] f(logic [W-1:0] d); return {d[W-2:0], d[W-1]}; endfunction
endclass
module top(input logic [15:0] i, output logic [15:0] o);
  assign o = R#(16)::f(i);
endmodule
