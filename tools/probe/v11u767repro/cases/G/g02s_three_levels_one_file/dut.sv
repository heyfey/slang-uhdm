package p;
virtual class acache;
  typedef int unsigned size_t;
  pure virtual function size_t size();
endclass
virtual class bmid extends acache;
endclass
  class clru extends bmid;
    extern virtual function size_t size();
  endclass
  function clru::size_t clru::size();
    return 3;
  endfunction
endpackage
module top;
  p::clru l;
  initial l = new;
endmodule
