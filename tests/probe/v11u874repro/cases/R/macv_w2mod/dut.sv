// verifier 874: return type ``VIRT I` in writer w2mod
interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
`define VIRT virtual
module m2;
  function `VIRT I f2();
  endfunction
endmodule
