class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  bit [31:0] v;
  function void f(int a, input bit gate);
    int loc;
    if (gate) s.put(int'(a));
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) s.put(v[a +: 2]);
  endtask
endclass
module top;
  c o;
endmodule
