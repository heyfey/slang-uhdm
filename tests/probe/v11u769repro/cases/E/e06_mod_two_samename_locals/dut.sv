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
    begin
      q#(int) tr;
      f = 0;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
