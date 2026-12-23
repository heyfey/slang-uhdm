module top();
  int i;
  initial begin
    i = 5;
    while ((i -= 1) > 0) ;
  end
endmodule
