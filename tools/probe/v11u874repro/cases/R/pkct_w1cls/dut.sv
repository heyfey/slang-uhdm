// verifier 874: return type `pk::C #(8)::t` in writer w1cls
package pk;
  typedef logic [3:0] t;
  class C #(int P = 1);
    typedef int t;
  endclass
endpackage
class c1;
  function pk::C #(8)::t f1();
  endfunction
endclass
