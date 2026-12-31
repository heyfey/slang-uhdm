class K;
  int q, w;
  function new();
    w = 1;
    randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  endfunction
endclass
module top;
  K k;
  initial k = new;
endmodule
