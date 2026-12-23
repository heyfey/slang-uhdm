package p;
  interface class A; pure virtual function int get(); endclass
  class k implements A;
    virtual function int get(); return 1; endfunction
  endclass
  function automatic int use_it(A h);
    return h.get();
  endfunction
endpackage
module top;
  p::k o;
  p::A h;
  int r;
  initial begin o = new; h = o; r = p::use_it(h); end
endmodule
