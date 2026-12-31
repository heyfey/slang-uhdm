// K2: a method returns `virtual I` where the file declares I
interface vif;
  logic a;
endinterface
class c;
  function virtual vif f();
  endfunction
endclass
