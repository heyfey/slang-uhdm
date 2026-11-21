class Pc #(int W = 4);
  static function int width(); return W; endfunction
endclass
module top(output int r, output int q);
  initial begin
    r = Pc#()::width();
    q = Pc#(9)::width();
  end
endmodule
