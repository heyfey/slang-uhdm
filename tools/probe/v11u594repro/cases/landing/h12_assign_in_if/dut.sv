class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) loc = a;
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) loc += a; else loc = loc + 1;
  endtask
endclass
module top;
  c o;
endmodule
