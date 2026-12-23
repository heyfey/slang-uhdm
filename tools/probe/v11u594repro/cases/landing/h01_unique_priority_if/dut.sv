class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    unique if (gate) s.put(a); else s.put(loc);
  endfunction
  task t(int a, input bit gate);
    int loc;
    priority if (gate) s.put(a);
  endtask
endclass
module top;
  c o;
endmodule
