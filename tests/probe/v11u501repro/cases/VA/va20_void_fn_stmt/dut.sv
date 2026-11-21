class U;
  static int cnt;
  static function void hit(int n); cnt += n; endfunction
endclass
module top(output int r);
  initial begin
    U::hit(2);
    void'(U::hit(3));
    r = U::cnt;
  end
endmodule
