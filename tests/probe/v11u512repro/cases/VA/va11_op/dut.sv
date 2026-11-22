module top();
  int a, b;
  initial begin
    a = 7;
    b = (a <<<= 2) + 1;
  end
endmodule
