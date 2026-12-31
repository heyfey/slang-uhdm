module top;
  int q, w;
  function void f();
    fork
      w = 1;
      randsequence(go) go : { q = 4; }; endsequence
    join_none
  endfunction
  initial f();
endmodule
