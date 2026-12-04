// the only reference is inside a class declared in the module
string label = "C";
module top;
  class C;
    function void show(); $display("%s", label); endfunction
  endclass
  initial begin C c; c = new; c.show(); end
endmodule
