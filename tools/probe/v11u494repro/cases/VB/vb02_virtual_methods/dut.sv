virtual class B;
  pure virtual function int f(int x);
  virtual function automatic int g(int x);
    int t;
    t = x;
    return t;
  endfunction
endclass
class D extends B;
  virtual function automatic int f(int x);
    int u;
    begin
      int v;
      v = x;
      u = v;
    end
    return u;
  endfunction
  protected function automatic int h(int x);
    int k;
    k = x;
    return k;
  endfunction
  local task automatic lt(input int x);
    int m;
    m = x;
  endtask
endclass
module dut(input int a, output int y);
  D d;
  int z;
  initial begin
    d = new;
    z = d.f(a) + d.g(a);
  end
  assign y = z;
endmodule
