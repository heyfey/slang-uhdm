module top;
  int r;
  initial begin
    r = $urandom_range(, 5);
    $fatal(, "x");
  end
endmodule
