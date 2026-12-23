typedef int i_t;
class C #(int W = 3);
  function void g(i_t k = W); endfunction
endclass
module top; C #(4) c; endmodule
