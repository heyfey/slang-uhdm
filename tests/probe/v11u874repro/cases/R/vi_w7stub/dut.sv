// verifier 874: return type `virtual I` in writer w7stub
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
class c7;
  extern function virtual I f7();
endclass
