// K2: a method returns `virtual interface I` where the file declares I
interface vif;
  logic a;
endinterface
class c;
  function virtual interface vif f();
  endfunction
endclass
