class K;
  static function automatic logic [3:0] inc(input logic [3:0] v);
    return v + 1;
  endfunction
endclass
module child(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  child u(.i(K::inc(a)), .o(y));
endmodule
