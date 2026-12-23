package p;
  interface class A;
    typedef logic [7:0] byte_t;
    pure virtual function byte_t get();
  endclass
  class k implements A;
    A::byte_t v;
    virtual function A::byte_t get(); return v; endfunction
    function void set(A::byte_t x); v = x; endfunction
  endclass
endpackage
module top; p::k o; endmodule
