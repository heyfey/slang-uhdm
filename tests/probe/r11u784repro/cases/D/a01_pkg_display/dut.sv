// pass 784 grid D: a package function returns a call of a function whose body is `$display(a); return a;`
package q;
  function int f(int a); $display(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
