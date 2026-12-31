// K2: a module function returns `virtual I` where the file declares I
interface vif;
  logic a;
endinterface
module top;
  function virtual vif f();
  endfunction
endmodule
