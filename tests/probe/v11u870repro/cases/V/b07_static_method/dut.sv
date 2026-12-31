class K;
  static int q, w;
  static function void f();
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = 2;
    end
  endfunction
endclass
module top;
  initial K::f();
endmodule
