package p;
  typedef int F;
  parameter F SO = 32'h8000_0001;
  virtual class s;
    pure virtual function void rs(F file = SO);
  endclass
endpackage
module top; endmodule
