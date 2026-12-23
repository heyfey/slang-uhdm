`define RD(TYPE) \
begin \
  res#(TYPE) tmp; \
end
package up;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    `RD(int)
  endfunction
endpackage
import up::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
