module top;
  int q, w;
  initial begin
    fork
      w = 1;
      randsequence(go) go : { q = 4; }; endsequence
    join_none
    wait fork;
    disable fork;
    w = 3;
  end
endmodule
