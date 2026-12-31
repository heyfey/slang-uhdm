class K;
  int q, w;
  function void f();
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  endfunction
endclass
module top;
  K k;
  initial begin k = new; k.f(); end
endmodule
