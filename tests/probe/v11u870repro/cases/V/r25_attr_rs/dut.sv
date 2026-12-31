module top;
  int q, w;
  initial begin
    w = 1;
    (* mark *) randsequence(go) go : { q = 4; }; endsequence
    w = 2;
  end
endmodule
