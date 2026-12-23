class C;
  static int cnt;
  static task st(input int x);
    int t;
    t = x;
    cnt = t;
  endtask
  static function int sf(int x);
    int u;
    begin
      int v;
      v = x;
      u = v;
    end
    return u;
  endfunction
endclass
module dut(input int a, output int y);
  int z;
  initial begin
    C::st(a);
    z = C::sf(a);
  end
  assign y = z;
endmodule
