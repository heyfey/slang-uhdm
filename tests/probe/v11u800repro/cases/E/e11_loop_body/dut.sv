module dut;
  initial begin
    repeat (2) fork join_none
    for (int i = 0; i < 2; i++) fork : l join_any : l
    while (0) fork : w join_none
  end
endmodule
