package p;
  parameter int SO = 7;
  class s #(type T = int);
    virtual function void rs(int file = SO); endfunction
  endclass
endpackage
module top; endmodule
