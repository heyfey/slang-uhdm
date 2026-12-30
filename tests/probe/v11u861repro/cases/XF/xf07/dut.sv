class C;
  function void f();
    int i;
    i = 0;
    for (; i < 3; i++) ;
  endfunction
endclass
module top;
  C c;
endmodule
