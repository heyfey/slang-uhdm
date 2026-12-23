class b0; function new(); endfunction endclass
class c extends b0; static bit gate; function void sink(int v); endfunction
 function new(int a);
 super.new();
 for (int i = 0; i < 2; i++) sink(a);
 endfunction
endclass
module top; endmodule
