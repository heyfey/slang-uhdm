package up;
  class q #(type T=int, type U=int);
  endclass
  function automatic void pf();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
module top;
  import up::*;
  initial pf();
endmodule
