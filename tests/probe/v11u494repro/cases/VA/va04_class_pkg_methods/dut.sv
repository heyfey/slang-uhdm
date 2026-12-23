package pk;
  class C;
    int m;
    function automatic int f(int x);
      int t;
      begin
        int u;
        u = x;
        t = u;
      end
      return t;
    endfunction
    task automatic tk(input int x);
      int w;
      fork
        begin
          int v;
          v = x;
          w = v;
        end
      join
      m = w;
    endtask
    static function automatic int sf(int x);
      int s;
      s = x;
      return s;
    endfunction
    function int g(int x);
      int n;
      begin
        int o;
        o = x;
        n = o;
      end
      return n;
    endfunction
  endclass
endpackage
module dut(input int a, output int y);
  import pk::*;
  C c;
  initial begin
    c = new;
    c.tk(a);
  end
  assign y = C::sf(a);
endmodule
