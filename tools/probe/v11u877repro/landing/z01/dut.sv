// landing 877 z01: hierarchical names as system-task arguments, indexed and through a generate loop
module leaf ();
  reg [7:0] x;
  reg [3:0] arr [0:3];
endmodule
module top ();
  leaf u ();
  genvar i;
  generate
    for (i = 0; i < 2; i = i + 1) begin : g
      leaf v ();
    end
  endgenerate
  initial begin
    $display("%d %d", u.x, top.u.x);
    $display("%d", u.arr[2]);
    $display("%d %d", g[1].v.x, g[0].v.arr[1]);
    u.x = 8'd1;
    g[1].v.arr[3] = u.x[3:0];
  end
endmodule
