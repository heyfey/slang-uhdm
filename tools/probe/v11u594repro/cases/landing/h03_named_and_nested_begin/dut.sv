class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) begin : blk s.put(a); end
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) begin s.put(loc); begin s.put(a); end end
  endtask
endclass
module top;
  c o;
endmodule
