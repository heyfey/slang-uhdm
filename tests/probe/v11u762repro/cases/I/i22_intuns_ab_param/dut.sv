package p;
  class abase #(int W = 1); typedef int unsigned td_t; endclass
  class zder extends abase #(2);
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
