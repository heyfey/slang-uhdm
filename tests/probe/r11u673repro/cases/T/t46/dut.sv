module top;
  logic [3:0] a;
  initial begin
    if (type(logic [3:0]) == type(logic [0:3])) $stop;
    if (type(int) == type(integer)) $stop;
    if (type(bit [31:0]) == type(int unsigned)) $stop;
  end
endmodule
