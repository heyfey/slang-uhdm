class c #(int N = 1); static bit gate; function void sink(int v); endfunction
 function void f(int a);
 for (int i = 0; i < 2; i++) sink(a);
 endfunction
endclass
module top; c #(2) x; c #(3) y; endmodule
