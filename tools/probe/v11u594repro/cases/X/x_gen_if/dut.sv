module top; bit gate; function void sink(int v); endfunction
 if (1) begin : g
 function void f(int a);
 if (gate) sink(a);
 endfunction
 end
endmodule
