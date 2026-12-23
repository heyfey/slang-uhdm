class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) begin int inner; inner = a; s.put(inner); end
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) begin automatic int inner = a; s.put(inner); end
  endtask
endclass
module top;
  c o;
endmodule
