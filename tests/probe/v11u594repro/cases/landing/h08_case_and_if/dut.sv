class sink_c;
  function void put(int x); endfunction
endclass
class c;
  sink_c s;
  int q[$];
  function void f(int a, input bit gate);
    int loc;
    case (a) 1: if (gate) s.put(a); default: s.put(loc); endcase
  endfunction
  task t(int a, input bit gate);
    int loc;
    if (gate) case (a) 1: s.put(a); default: ; endcase
  endtask
endclass
module top;
  c o;
endmodule
