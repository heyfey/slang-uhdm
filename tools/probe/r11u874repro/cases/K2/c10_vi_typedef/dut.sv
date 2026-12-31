// K2: a method returns a typedef of `virtual I`
interface vif;
  logic a;
endinterface
typedef virtual vif vif_t;
class c;
  function vif_t f();
  endfunction
endclass
