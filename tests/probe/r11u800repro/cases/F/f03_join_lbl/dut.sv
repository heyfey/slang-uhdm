module top;
  int x;
  initial begin
    fork : n
    join : n
    x = 1;
  end
endmodule
