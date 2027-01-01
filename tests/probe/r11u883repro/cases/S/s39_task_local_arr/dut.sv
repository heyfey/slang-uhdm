module t(input clk, output logic signed [7:0] o);
  task automatic tk(input logic signed [7:0] a);
    reg signed [7:0] m [3:0];
    m[0] = a;
    o = m[0];
  endtask
  always @(posedge clk) tk(o);
endmodule
