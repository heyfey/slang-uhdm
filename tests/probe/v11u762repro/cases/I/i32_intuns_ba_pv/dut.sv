package p;
  class zbase; typedef int unsigned td_t; endclass
  virtual class ader extends zbase;
    pure virtual function td_t get();
  endclass
  class zzimpl extends ader;
    virtual function td_t get();
    endfunction
  endclass
endpackage
module top;
  p::zzimpl h;
  initial h = new;
endmodule
