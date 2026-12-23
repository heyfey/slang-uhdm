class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    for (int i = 0; i < a; i++) if (gate) s.put(a);
  endfunction
  task t(int a, input bit gate);
    int loc;
    foreach (q[i]) if (gate) s.put(a);
  endtask
endclass
module top;
  c o;
endmodule
