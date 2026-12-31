module top;
  int q, w;
  initial fork : nf
    begin : nb
      begin
        randsequence(go) go : { q = 4; }; endsequence
        w = 1;
      end
    end
  join
endmodule
