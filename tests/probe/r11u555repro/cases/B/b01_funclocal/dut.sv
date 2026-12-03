// r11u555 grid B cell b01 — a package class method: one local, one bad
// statement (two body items, slang v12.2 wraps the list).
package pb01_555;
  class hold555 #(type T=int);
    int k;
    function void m(); T t; k = t.gt(); endfunction
  endclass
endpackage
module topb01_555;
  initial $display("hi");
endmodule
