class c; static bit gate; function void sink(int v); endfunction
 function void f(int a);
 if (gate) sink(a);
 endfunction
endclass
module top; endmodule
