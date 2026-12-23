class C;
  static function int f(int a); return a + 1; endfunction
endclass
module top(input int i, output int r);
  if (1) begin : g
    function automatic int h(int x); return C::f(x); endfunction
    assign r = h(i);
  end
endmodule
