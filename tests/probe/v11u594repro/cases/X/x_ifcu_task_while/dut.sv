interface ifc; bit gate; function void sink(int v); endfunction
 task f(int a);
 while (a > 0) gate = 0;
 endtask
endinterface
module top; endmodule
