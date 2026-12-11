module top #(parameter type T = logic [11:0]) ();
  int i;
  initial begin
    if (type(logic [3:0]) == type(logic [4:0])) $stop;
  end
endmodule
