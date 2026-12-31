class c #(int P = 1);
  extern function c #(P) f();
endclass
function c #(P) c::f();
endfunction
module top;
  c #(3) a;
endmodule
