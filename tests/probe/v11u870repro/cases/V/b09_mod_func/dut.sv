module top;
  int q, w;
  function int f();
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = 2;
    end
    return w;
  endfunction
  initial w = f();
endmodule
