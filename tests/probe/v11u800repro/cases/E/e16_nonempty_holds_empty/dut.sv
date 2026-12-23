module dut;
  int x;
  initial begin
    fork : o
      x = 1;
      fork : i join_none : i
      begin fork join_any end
    join : o
  end
endmodule
