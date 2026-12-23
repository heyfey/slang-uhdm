class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) s.put(this.q[0]); else s.put(q.size());
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) s = null; else s.put(a);
  endtask
endclass
module top;
  c o;
endmodule
