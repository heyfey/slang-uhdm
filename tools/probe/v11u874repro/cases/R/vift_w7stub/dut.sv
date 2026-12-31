// verifier 874: return type `vif_t` in writer w7stub
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
typedef virtual I vif_t;
class c7;
  extern function vif_t f7();
endclass
