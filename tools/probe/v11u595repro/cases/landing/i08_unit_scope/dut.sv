interface class A; pure virtual function int get(); endclass
class k implements A;
  virtual function int get(); return 1; endfunction
endclass
module top; k o; endmodule
