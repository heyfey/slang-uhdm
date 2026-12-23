class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) return; s.put(a);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) begin s.put(a); return; end
  endtask
endclass
module top;
  c o;
endmodule
