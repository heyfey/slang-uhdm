// r11u555 grid B cell b05 — the bad statement nested in an if inside a
// three-statement body with a return.
package pb05_555;
  class hold555 #(type T=int);
    int k;
    function int m(T t);
      k = 1;
      if (k > 0) k = t.gt();
      return k;
    endfunction
  endclass
endpackage
module topb05_555;
  initial $display("hi");
endmodule
