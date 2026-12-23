module top;
  int x;
  initial begin
    fork : n
    join_any
    x = 1;
  end
endmodule
