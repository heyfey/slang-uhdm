interface ifc;
  int d;
  task automatic put(input int x);
    int t;
    begin
      int u;
      u = x;
      t = u;
    end
    d = t;
  endtask
endinterface
module dut(input int a, output int y);
  for (genvar g = 0; g < 2; g++) begin : G
    ifc i();
    initial i.put(a + g);
  end
  assign y = G[0].i.d;
endmodule
