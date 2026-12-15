package p;
  parameter int SO = 7;
  class s;
    virtual function void rs(int file = SO); endfunction
  endclass
endpackage
module top;
  import p::*;
  s h;
  initial begin h = new; h.rs(); end
endmodule
