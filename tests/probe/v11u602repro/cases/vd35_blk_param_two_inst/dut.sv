module sub #(parameter int N = 2)(output int o);
  initial begin
    int la [N-1:0];
    la[0] = N;
    o = la[0];
  end
endmodule
module top(output int o1, output int o2);
  sub #(.N(2)) a(.o(o1));
  sub #(.N(4)) b(.o(o2));
endmodule
