// K2: a method returns `virtual I.mp` where the file declares I and its modport
interface vif;
  logic a;
  modport mp(input a);
endinterface
class c;
  function virtual vif.mp f();
  endfunction
endclass
