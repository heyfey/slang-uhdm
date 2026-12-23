package p;
  class abase; typedef int unsigned td_t; endclass
  class bmid extends abase; endclass
  class cmid extends bmid; endclass
  class zder extends cmid;
    function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zder h;
  initial h = new;
endmodule
