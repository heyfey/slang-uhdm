module top #(parameter type T = logic [11:0]) ();
  int i;
  initial begin
    if (type(T) != type(logic [11:0])) $stop;
  end
endmodule
