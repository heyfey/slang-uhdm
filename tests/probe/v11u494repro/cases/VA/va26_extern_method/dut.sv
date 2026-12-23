class C;
  extern function int f(int x);
  extern task tk(input int x, output int o);
endclass
function automatic int C::f(int x);
  int t;
  begin
    int u;
    u = x;
    t = u;
  end
  return t;
endfunction
task automatic C::tk(input int x, output int o);
  fork
    begin
      int w;
      w = x;
      o = w;
    end
  join
endtask
module dut(input int a, output int y);
  C c;
  int z;
  initial begin
    c = new;
    z = c.f(a);
  end
  assign y = z;
endmodule
