package up;
  typedef struct packed {logic a; logic b;} s_t;
  class res #(type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(s_t) tmp;
    end
  endfunction
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::comp c;
  initial c = new;
endmodule
