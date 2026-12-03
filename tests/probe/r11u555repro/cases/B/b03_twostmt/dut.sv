// r11u555 grid B cell b03 — no local, two statements, the FIRST bad.
package pb03_555;
  class hold555 #(type T=int);
    int k;
    function void m(T t); k = t.gt(); k = 2; endfunction
  endclass
endpackage
module topb03_555;
  initial $display("hi");
endmodule
