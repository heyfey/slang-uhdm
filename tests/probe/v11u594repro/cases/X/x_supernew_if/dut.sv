class b0; function new(); endfunction endclass
class c extends b0; static bit gate; function void sink(int v); endfunction
 function new(int a);
 super.new();
 if (gate) sink(a);
 endfunction
endclass
module top; endmodule
