package p;
  interface class R; pure virtual function void fr(); endclass
  interface class X extends R; pure virtual function void fx(); endclass
  interface class Y extends R; pure virtual function void fy(); endclass
  interface class Z extends Y, X; endclass
  class k implements Z;
    virtual function void fr(); endfunction
    virtual function void fx(); endfunction
    virtual function void fy(); endfunction
  endclass
endpackage
module top; p::k o; endmodule
