// verifier 874: return type `virtual I #(8)` in writer w4ext
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
class c4;
  extern function virtual I #(8) f4();
endclass
function virtual I #(8) c4::f4();
endfunction
