module top;
  int x;
  initial begin
    fork
    join_none
    x = 1;
  end
endmodule
