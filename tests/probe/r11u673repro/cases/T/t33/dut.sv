module top #(parameter type T = logic [11:0]) ();
  int i;
  initial begin
    if (type(int) === type(int)) $stop;
  end
endmodule
