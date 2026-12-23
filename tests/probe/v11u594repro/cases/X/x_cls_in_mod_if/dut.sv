module top;
class c; static bit gate; function void sink(int v); endfunction
 task f(int a);
 if (gate) sink(a);
 endtask
endclass
endmodule
