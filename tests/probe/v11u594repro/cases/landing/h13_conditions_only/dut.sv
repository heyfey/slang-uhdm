class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (a == loc) s.put(1);
  endfunction
  task t(int a, input bit gate);
    int loc;
    while (loc < a) loc++;
  endtask
endclass
module top;
  c o;
endmodule
