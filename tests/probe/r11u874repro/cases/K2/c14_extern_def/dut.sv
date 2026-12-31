// K2: an extern method returns `virtual I`, with its out-of-block body
interface vif;
  logic a;
endinterface
class c;
  extern function virtual vif f();
endclass
function virtual vif c::f();
endfunction
