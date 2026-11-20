module dut(input int a, output int y);
  typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
  int z;
  function automatic void vf(input int x, output int o);
    int t;
    t = x;
    o = t;
  endfunction
  function automatic s_t sf(int x);
    s_t r;
    r = x;
    return r;
  endfunction
  task automatic tn();
    int w;
    w = 1;
    z = w;
  endtask
  task static ts(input int x);
    int v;
    v = x;
    z = v;
  endtask
  task tp(input int x);
    automatic int u;
    u = x;
    z = u;
  endtask
  int o;
  initial begin
    vf(a, o);
    tn();
    ts(a);
    tp(a);
  end
  assign y = sf(a) + o;
endmodule
