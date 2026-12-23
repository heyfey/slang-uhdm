module top;
  int x;
  initial begin
    fork : n
      x = 2;
    join_any : n
    x = 1;
  end
endmodule
