module top;
  logic [3:0] a;
  initial begin
    if (type(a) == type(logic [3:0])) $stop;
  end
endmodule
