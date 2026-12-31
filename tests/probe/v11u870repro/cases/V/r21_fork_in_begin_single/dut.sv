module top;
  int q, w;
  initial fork
    begin
      randsequence(go) go : { q = 4; }; endsequence
    end
    w = 2;
  join
endmodule
