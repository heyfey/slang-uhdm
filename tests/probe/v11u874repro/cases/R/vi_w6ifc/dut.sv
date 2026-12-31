// verifier 874: return type `virtual I` in writer w6ifc
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
interface class c6;
  pure virtual function virtual I f6();
endclass
