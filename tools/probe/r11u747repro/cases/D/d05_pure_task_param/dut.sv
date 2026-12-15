package p;
  parameter int SO = 7;
  virtual class s;
    pure virtual task rs(int file = SO);
  endclass
endpackage
module top; endmodule
