class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module sub #(parameter int M = 1) (output logic [7:0] o);
  assign o = C#(M)::f(1);
endmodule
module top (output logic [7:0] y, z);
  sub #(2) u1 (.o(y));
  sub #(3) u2 (.o(z));
endmodule
