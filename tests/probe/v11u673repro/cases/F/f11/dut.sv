module top;
  int r;
  initial begin
    r = 0;
    if (type(reg [3:0]) == type(logic [3:0])) r = 1;
  end
endmodule
