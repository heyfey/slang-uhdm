class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) q.push_back(a);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) q.push_front(loc); else q.delete(a);
  endtask
endclass
module top;
  c o;
endmodule
