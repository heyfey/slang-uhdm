package p; bit gate; function void sink(int v); endfunction
 function void f(int a);
 if (gate) sink(a);
 endfunction
endpackage
module top; endmodule
