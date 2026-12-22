// pass 784 grid D: b01 with the method defined in the class body
package q;
  function int f(int a); $display(a); return a; endfunction
  class C;
    function int g(int v); return f(v); endfunction
  endclass
endpackage
module top;
endmodule
