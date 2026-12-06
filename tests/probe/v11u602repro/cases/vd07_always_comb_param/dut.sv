module top #(parameter int N = 3)(output int o);
  always_comb begin
    int la [N-1:0];
    la[0] = 1;
    o = la[0];
  end
endmodule
