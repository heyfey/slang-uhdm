class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) if (a > 0) if (loc > 0) s.put(a);
  endfunction
  task t(int a, input bit gate);
    int loc;
    while (gate) while (a > 0) begin s.put(a); a--; end
  endtask
endclass
module top;
  c o;
endmodule
