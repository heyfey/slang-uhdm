package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
import up::*;
class env extends comp;
  function new(); super.new(); endfunction
endclass
interface ifc;
  logic a;
endinterface
module top;
  ifc i();
  env e;
  initial e = new;
endmodule
