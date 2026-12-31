// K2: a pure virtual method returns `virtual I` where the file declares I
interface vif;
  logic a;
endinterface
virtual class c;
  pure virtual function virtual vif f();
endclass
