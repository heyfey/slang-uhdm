package p;
  virtual class c;
    typedef string size_t;
    pure virtual function size_t size();
  endclass
  class d extends c;
    virtual function size_t size(); return ""; endfunction
  endclass
endpackage
module top;
  p::d h; initial h = new;
endmodule
