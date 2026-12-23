class b0; virtual function void f(int a); endfunction endclass
class c extends b0; static bit gate; function void sink(int v); endfunction
 virtual function void f(int a);
 if (gate) sink(a);
 endfunction
endclass
module top; endmodule
