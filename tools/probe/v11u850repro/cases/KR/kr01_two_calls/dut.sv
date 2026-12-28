class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  assign y = C#(4)::f(1) + C#(4)::f(2);
endmodule
