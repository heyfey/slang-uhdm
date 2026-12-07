typedef int i_t;
class R #(int W = 1);
  extern function void g(i_t k = 1);
endclass
function void R::g(i_t k); endfunction
module top; R #(2) r; endmodule
