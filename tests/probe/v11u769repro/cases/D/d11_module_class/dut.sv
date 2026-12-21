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
module top;
  import up::*;
  class mc;
    comp c;
  endclass
  comp c;
  mc m;
  initial c = new;
endmodule
