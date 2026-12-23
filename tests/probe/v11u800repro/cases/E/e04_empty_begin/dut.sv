module dut;
  initial begin
    fork : n begin end join_any : n
    fork begin : b end : b join_none
  end
endmodule
