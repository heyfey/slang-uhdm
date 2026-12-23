package up;
  typedef struct packed {logic a; logic b;} s_t;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(s_t) tr;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
