module top(input logic clk, input logic [3:0] a, output logic [3:0] o);
  task automatic t(input logic [3:0] v);
    t1: if (v[0]) o = v;
  endtask
  initial begin
    o = 4'd0;
    d1: do o = o + 4'd1; while (o < 4'd3);
    f1: forever begin
      @(posedge clk);
      t(a);
    end
  end
endmodule
