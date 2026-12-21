package up;
  class q #(int N=2, type T=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(4, int) tr;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
