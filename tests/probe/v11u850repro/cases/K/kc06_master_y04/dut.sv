class C #(parameter int N = 2);
  static function int size(int k);
    return N + k;
  endfunction
endclass
class E;
  static function int one();
    return 1;
  endfunction
endclass
module top (output logic [7:0] y0, y1, y2, y3);
  assign y0 = C#(8)::size(3);
  assign y1 = E::one();
  assign y2 = C#(4)::size(1);
  logic [7:0] w = C#(8)::size(2);
  always_comb y3 = C#(8)::size(5);
endmodule
