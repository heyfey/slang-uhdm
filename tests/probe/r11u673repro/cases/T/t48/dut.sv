module top;
  logic [3:0] a;
  initial begin
    if ((type(logic) == type(logic))) $stop;
    if (!(type(logic) == type(logic))) $stop;
    if (type(logic) == type(logic) && a[0]) $stop;
  end
endmodule
