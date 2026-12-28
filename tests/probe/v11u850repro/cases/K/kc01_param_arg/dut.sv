class C #(parameter int N = 2);
  static function int f(int k);
    return N + k;
  endfunction
endclass
module top (output logic [7:0] y);
  localparam int P = 3;
  assign y = C#(4)::f(P);
endmodule
