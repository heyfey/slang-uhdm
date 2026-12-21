package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    q#(int) tr;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
