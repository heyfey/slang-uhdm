module top;
  class c #(type T = int);
    int v;
    function void f();
      T t;
      v = 1;
      t.x = v;
    endfunction
  endclass
endmodule
