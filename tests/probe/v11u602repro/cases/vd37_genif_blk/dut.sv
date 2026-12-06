module top #(parameter int N = 3)(output int o);
  if (N > 1) begin : gi
    initial begin
      int la [N-1:0];
      la[0] = 1;
      o = la[0];
    end
  end
endmodule
