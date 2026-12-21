package p;
  class abase; typedef int unsigned td_t; endclass
  virtual class zder extends abase;
    pure virtual function td_t get();
  endclass
  class zzimpl extends zder;
    virtual function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zzimpl h;
  initial h = new;
endmodule
