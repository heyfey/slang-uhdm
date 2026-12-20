package p;
  virtual class cache;
    typedef struct packed { logic [3:0] a; } size_t;
    pure virtual function size_t size();
  endclass
endpackage
module top;
  p::cache l;
endmodule
