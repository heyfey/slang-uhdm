class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    if (gate) $display("%0d %0d", a, loc);
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) $display("%s", $sformatf("%0d", a));
  endtask
endclass
module top;
  c o;
endmodule
