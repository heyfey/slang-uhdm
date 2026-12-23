class C #(type T = int);
  function void g(T k = 0); endfunction
endclass
module top; C #(byte) c; endmodule
