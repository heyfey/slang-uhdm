interface ifc(input logic clk);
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
  modport mp(import put);
endinterface
program prg(input int a);
  task automatic run(input int x);
    int p;
    fork
      begin
        int q;
        q = x;
        p = q;
      end
    join
  endtask
  initial run(a);
endprogram
module dut(input logic clk, input int a, output int y);
  ifc i0(clk);
  ifc i1(clk);
  prg p0(a);
  initial begin
    i0.put(a);
    i1.put(a);
  end
  assign y = i0.d;
endmodule
