module top;
  task automatic t(int a = 1, int b = 2, int c = 3); $display(a, b, c); endtask
  logic clk;
  always @(posedge clk) begin
    t(, 2, 3);
    t(, , 3);
    t(1, , );
  end
endmodule
