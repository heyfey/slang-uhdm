class base; endclass
class R #(type T = int);
  function void g(base b = null); endfunction
endclass
module top; R #(int) r; endmodule
