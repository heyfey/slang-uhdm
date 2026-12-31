// verifier 874: return type `virtual I` in writer w2mod
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
module m2;
  function virtual I f2();
  endfunction
endmodule
