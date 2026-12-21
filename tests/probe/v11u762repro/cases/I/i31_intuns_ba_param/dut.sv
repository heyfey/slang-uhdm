package p;
  class zbase #(int W = 1); typedef int unsigned td_t; endclass
  class ader extends zbase #(2);
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::ader h;
  initial h = new;
endmodule
