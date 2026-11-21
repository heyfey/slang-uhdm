class Acc;
  static int tot;
  static task bump(int n); tot += n; endtask
  static function int peek(int k); return tot + k; endfunction
endclass
module top(output int r);
  initial begin
    Acc::bump(4);
    r = Acc::peek(2);
  end
endmodule
