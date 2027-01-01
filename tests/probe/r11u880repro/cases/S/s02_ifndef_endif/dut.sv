module m;
  integer num;
  initial begin
`ifndef verilator #1; `endif
    num = 1;
  end
endmodule
