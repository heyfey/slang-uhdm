package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    function new();
      bit f;
      begin
        q#(int) tr;
        f = 1;
      end
    endfunction
  endclass
endpackage
module top;
  import up::*;
  comp c;
  initial c = new;
endmodule
