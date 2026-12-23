// r11u555 grid B cell b07 — a class at compilation-unit scope, method with
// two locals and a bad dotted call as an expression statement.
class base555;
  function int gt(); return 1; endfunction
endclass
class hold555 #(type T=int) extends base555;
  function void m();
    T t;
    int j;
    j = t.gt();
  endfunction
endclass
module topb07_555;
  initial $display("hi");
endmodule
