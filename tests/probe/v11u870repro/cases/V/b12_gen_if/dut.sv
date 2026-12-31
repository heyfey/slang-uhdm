module top #(parameter int P = 1);
  int q, w;
  if (P == 1) begin : gi
    initial begin
      w = 8'd3;
      randsequence(go) go : { q = 4; }; endsequence
    end
  end
  else begin : ge
    initial w = 2;
  end
endmodule
