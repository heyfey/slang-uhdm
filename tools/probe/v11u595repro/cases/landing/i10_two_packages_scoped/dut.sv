package pa;
  interface class A; pure virtual function int get(); endclass
endpackage
package pb;
  class k implements pa::A;
    virtual function int get(); return 1; endfunction
  endclass
endpackage
module top; pb::k o; endmodule
