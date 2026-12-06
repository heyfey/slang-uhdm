interface ifc; bit gate; function void sink(int v); endfunction
 function void f(int a);
 if (gate) sink(a);
 endfunction
endinterface
module m; endmodule
module top; m u(); endmodule
bind m ifc i();
