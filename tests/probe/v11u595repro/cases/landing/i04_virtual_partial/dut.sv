package p;
  interface class A;
    pure virtual function int get();
    pure virtual task run(int n);
  endclass
  virtual class part implements A;
    virtual function int get(); return 1; endfunction
    pure virtual task run(int n);
  endclass
  class k extends part;
    virtual task run(int n); endtask
  endclass
endpackage
module top; p::k o; endmodule
