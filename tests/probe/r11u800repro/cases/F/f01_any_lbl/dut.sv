module top;
  int x;
  initial begin
    fork : n
    join_any : n
    x = 1;
  end
endmodule
