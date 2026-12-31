// verifier 874: return type `vif_t` in writer w1cls
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
typedef virtual I vif_t;
class c1;
  function vif_t f1();
  endfunction
endclass
