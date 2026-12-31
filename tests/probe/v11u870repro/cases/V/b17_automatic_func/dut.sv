module top;
  int q, w;
  function automatic void f();
    int loc = 3;
    begin
      randsequence(go) go : { q = 4; }; endsequence
      w = loc;
    end
  endfunction
  initial f();
endmodule
