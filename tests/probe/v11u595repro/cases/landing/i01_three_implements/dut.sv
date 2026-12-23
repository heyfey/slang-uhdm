package p;
  interface class A; pure virtual function void fa(); endclass
  interface class B; pure virtual function void fb(); endclass
  interface class C; pure virtual function void fc(); endclass
  class k implements C, A, B;
    virtual function void fa(); endfunction
    virtual function void fb(); endfunction
    virtual function void fc(); endfunction
  endclass
endpackage
module top; p::k o; endmodule
