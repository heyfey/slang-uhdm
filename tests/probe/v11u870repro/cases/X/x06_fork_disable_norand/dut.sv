module top;
  int q, w;
  initial begin : outer
    fork
      disable outer;
      q = 4;
    join
    w = 4;
  end
endmodule
