module dut(input logic a);
  initial begin
    if (a) fork join_none
    else fork : w join_any : w
  end
endmodule
