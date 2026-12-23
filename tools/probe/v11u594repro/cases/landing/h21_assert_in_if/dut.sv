class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) assert (a > 0) s.put(a); else s.put(loc);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) assert (a > 0);
  endtask
endclass
module top;
  c o;
endmodule
