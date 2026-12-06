module top; bit gate; function void sink(int v); endfunction
 export "DPI-C" function f;
 function void f(int a);
 if (gate) sink(a);
 endfunction
endmodule
