interface automatic ifc(input int a);
  int g;
  initial begin
    if (a > 0) begin
      int t;
      t = a - 1;
      g = t;
    end
  end
endinterface
module dut(input int a, output int y);
  ifc i(a);
  assign y = i.g;
endmodule
