module dut;
  initial begin
    lb: fork join_any
    lc: fork join_none : lc
    ld: fork join : ld
  end
endmodule
