interface ifc; bit gate; function void sink(int v); endfunction
 task f(int a);
 if (gate) sink(a);
 endtask
endinterface
module top; endmodule
