class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    while (a > 0) begin if (gate) s.put(a); a--; end
  endfunction
  task t(int a, input bit gate);
    int loc;
    do begin s.put(a); a--; end while (a > 0 && gate);
  endtask
endclass
module top;
  c o;
endmodule
