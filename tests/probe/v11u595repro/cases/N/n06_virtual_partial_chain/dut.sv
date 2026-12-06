interface class I1;
  pure virtual function void a();
endclass
interface class I2;
  pure virtual function void b();
endclass
virtual class V implements I1;
  pure virtual function void a();
endclass
class C extends V implements I2;
  virtual function void a(); endfunction
  virtual function void b(); endfunction
endclass
module top;
endmodule
