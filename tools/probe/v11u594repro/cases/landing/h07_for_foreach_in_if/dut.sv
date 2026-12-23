class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) for (int i = 0; i < a; i++) s.put(a);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) foreach (q[i]) s.put(q[i] + a);
  endtask
endclass
module top;
  c o;
endmodule
