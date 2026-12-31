// K2: a `virtual I` formal and property (not a return variable: outside the law)
interface vif;
  logic a;
endinterface
class c;
  virtual vif p;
  function void f(virtual vif v);
  endfunction
endclass
