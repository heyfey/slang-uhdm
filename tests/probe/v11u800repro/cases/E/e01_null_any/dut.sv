module dut;
  initial begin
    fork : n ; join_any : n
    fork ; join_none
  end
endmodule
