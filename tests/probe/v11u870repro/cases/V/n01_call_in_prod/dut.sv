module top;
  int q, w;
  function int g(int a); return a + 1; endfunction
  initial begin
    w = 1;
    randsequence(go) go : { q = g(w); }; endsequence
    w = 2;
  end
endmodule
