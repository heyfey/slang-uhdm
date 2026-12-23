module dut;
  int x;
  initial begin
    fork : a x = 1; join_any : a
    fork : b x = 2; x = 3; join_none : b
    fork x = 4; join_any
  end
endmodule
