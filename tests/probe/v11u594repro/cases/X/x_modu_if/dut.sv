module m; bit gate; function void sink(int v); endfunction
 function void f(int a);
 if (gate) sink(a);
 endfunction
endmodule
module top; endmodule
