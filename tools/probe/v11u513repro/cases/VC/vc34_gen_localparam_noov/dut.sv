class R;
  localparam int L = 3;
  static function int f(int a); return a + L; endfunction
endclass
module top(output int r [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign r[i] = R::f(i);
  end
endmodule
