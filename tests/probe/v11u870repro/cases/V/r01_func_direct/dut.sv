module top;
  int q, w;
  function int f();
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
    return w;
  endfunction
  initial q = f();
endmodule
