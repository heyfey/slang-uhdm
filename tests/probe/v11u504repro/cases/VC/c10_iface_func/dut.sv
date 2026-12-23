// v11u504 VC/c10_iface_func: attack grid of pass 504.
interface I; function int f (int a); return a + 1; endfunction
 function int c (int x); return f(x); endfunction
endinterface
module top; I i(); int r; initial r = i.c(1); endmodule
