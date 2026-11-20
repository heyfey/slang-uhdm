class C;
  int m;
  function new(int x);
    int t;
    begin
      int u;
      u = x;
      t = u;
    end
    m = t;
  endfunction
  function automatic C clone();
    C c;
    c = new(m);
    return c;
  endfunction
endclass
module dut(input int a, output int y);
  C c, d;
  int z;
  initial begin
    c = new(a);
    d = c.clone();
    z = d.m;
  end
  assign y = z;
endmodule
