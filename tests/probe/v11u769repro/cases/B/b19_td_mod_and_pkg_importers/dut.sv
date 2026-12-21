package up;
  typedef logic signed [63:0] it_t;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(it_t) tr;
      f = 1;
    end
  endfunction
endpackage
package ap;
  import up::*;
  class env;
    comp c;
  endclass
endpackage
module top;
  import up::*;
  import ap::*;
  comp c;
  env e;
  initial c = new;
endmodule
