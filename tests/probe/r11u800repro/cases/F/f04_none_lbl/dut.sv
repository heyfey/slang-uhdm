module top;
  int x;
  initial begin
    fork : n
    join_none : n
    x = 1;
  end
endmodule
