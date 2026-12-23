class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) fork s.put(a); join
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) fork s.put(a); s.put(loc); join_none
  endtask
endclass
module top;
  c o;
endmodule
