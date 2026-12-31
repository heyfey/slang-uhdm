// K2: a method returns `virtual I #(8)` where the file declares I
interface vif #(parameter W = 1);
  logic [W-1:0] a;
endinterface
class c;
  function virtual vif #(8) f();
  endfunction
endclass
