class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  function automatic int h(); return C#(4)::f(1); endfunction
  assign y = h();
endmodule
