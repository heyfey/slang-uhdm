class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    repeat (a) s.put(loc);
  endfunction
  task t(int a, input bit gate);
    int loc;
    forever begin if (gate) break; s.put(a); end
  endtask
endclass
module top;
  c o;
endmodule
