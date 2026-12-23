module top;
  int r;
  initial begin
    r = 0;
    if (type(integer) == type(logic signed [31:0])) r = 1;
  end
endmodule
