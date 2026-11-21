class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top #(parameter bit E = 1)(input int i, output int r);
  if (E) begin : g
    assign r = C::f(i);
  end
endmodule
