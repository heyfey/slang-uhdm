package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function void run();
  endclass
  function void comp::run();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
