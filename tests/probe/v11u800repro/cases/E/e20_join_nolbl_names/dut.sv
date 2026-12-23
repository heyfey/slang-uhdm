module dut;
  initial begin
    fork : a join
    fork : b join_none
    fork : c join_any
  end
endmodule
