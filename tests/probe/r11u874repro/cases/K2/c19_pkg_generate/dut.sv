// K2: a package class method returns `virtual I`, the class used by a module instantiated in a generate loop
interface vif;
  logic a;
endinterface
package p;
  class c;
    function virtual vif f();
    endfunction
  endclass
endpackage
module m;
  p::c h;
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    m u();
  end
endmodule
