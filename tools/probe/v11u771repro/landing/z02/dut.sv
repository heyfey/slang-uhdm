package up;
  typedef int unsigned cnt_t;
  class res #(type T = int);
  endclass
  class comp;
    extern function new();
  endclass
  class agent;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(cnt_t) tmp;
    end
  endfunction
  function agent::new();
    begin
      res#(cnt_t) tmp;
      res#(shortint) other;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class ac extends comp;
  endclass
endpackage
package bp;
  import up::*;
  class bc extends agent;
  endclass
endpackage
package ep;
  import ap::*;
  import bp::*;
  class ec extends ac;
    bc sub;
  endclass
endpackage
import ep::*;
class env extends ec;
endclass
module top;
  env e;
  initial e = new;
endmodule
