class c; static bit gate; function void sink(int v); endfunction
 extern function void f(int a);
endclass
function void c::f(int a);
 if (gate) sink(a);
endfunction
module top; endmodule
