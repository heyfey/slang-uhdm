program pr; bit gate; function void sink(int v); endfunction
 function void f(int a);
 for (int i = 0; i < 2; i++) sink(a);
 endfunction
endprogram
module top; endmodule
