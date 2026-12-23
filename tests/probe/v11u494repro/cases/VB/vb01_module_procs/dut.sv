module dut(input logic clk, input int a, output int y);
  int z, w;
  initial fork
    int fd;
    begin
      int p;
      p = a;
      z = p;
    end
  join
  always_comb begin
    int q;
    q = a;
    w = q;
  end
  always @(posedge clk) begin
    int r;
    r = a;
  end
  final begin
    int s;
    s = a;
  end
  assign y = z + w;
endmodule
