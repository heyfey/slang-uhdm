class R #(parameter int W = 8, parameter int K = 1);
  static function logic [W-1:0] f(logic [W-1:0] d); return d + K; endfunction
endclass
module top(input logic [3:0] i, output logic [3:0] o);
  assign o = R#(.W(4))::f(i);
endmodule
