class c; static bit gate; function void sink(int v); endfunction
 virtual function void f(int a);
 if (gate) sink(a);
 endfunction
endclass
class c2 extends c; endclass
module top; endmodule
