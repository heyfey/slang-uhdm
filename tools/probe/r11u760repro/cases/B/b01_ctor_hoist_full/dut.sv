package p;
  class base; endclass
  class res #(type T=int) extends base;
    T v;
    function T read(); return v; endfunction
  endclass
  class comp;
    int detail;
    extern function new();
  endclass
  function comp::new();
    base rsrc;
    bit found;
    begin
      res#(int) x;
      found = $cast(x, rsrc);
      if (found) detail = x.read();
    end
  endfunction
endpackage
import p::*;
class env extends comp;
  function new(); super.new(); endfunction
endclass
interface ifc;
  logic a;
endinterface
module dut(ifc i);
endmodule
module top;
  ifc i();
  dut d(i);
  env e;
  initial e = new;
endmodule
