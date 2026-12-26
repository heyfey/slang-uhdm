// § std2023Default833: the pair of array_map with `sum` for `map`: 1800-2017 reads it, the law does not fire
module top(output int o);
  int q[4] = '{1, 2, 3, 4};
  int r[4];
  initial begin
    o = q.sum() with (item + 1);
  end
endmodule
