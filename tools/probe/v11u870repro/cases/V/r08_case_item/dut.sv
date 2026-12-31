module top;
  int q, w;
  initial begin
    case (w)
      0: randsequence(go) go : { q = 4; }; endsequence
      default: w = 2;
    endcase
    w = 5;
  end
endmodule
