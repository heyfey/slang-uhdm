class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) s.put(a); else if (a > 1) s.put(loc); else s.put(a + loc);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) begin if (a > 2) s.put(a); end
  endtask
endclass
module top;
  c o;
endmodule
