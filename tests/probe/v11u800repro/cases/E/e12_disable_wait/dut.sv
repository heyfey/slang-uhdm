module dut;
  initial begin
    fork join_none
    disable fork;
    wait fork;
    fork : z join_any : z
    wait fork;
  end
endmodule
