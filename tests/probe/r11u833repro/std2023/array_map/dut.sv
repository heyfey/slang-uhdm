// § std2023Default833: the array method `map` (1800-2023); 1800-2017 rejects it, Surelog v2.3 reads it
module top(output int o);
  int q[4] = '{1, 2, 3, 4};
  int r[4];
  initial begin
    r = q.map() with (item + 1);
    o = r[0];
  end
endmodule
