module dut;
  initial begin
    fork : o
      fork : i join_any : i
    join_none : o
    fork
      fork join_none
    join_any
  end
endmodule
