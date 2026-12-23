package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function void put(q#(int) tr);
  endclass
  function void comp::put(q#(int) tr);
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
