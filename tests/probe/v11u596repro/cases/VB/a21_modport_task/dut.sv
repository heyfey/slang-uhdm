interface bus_t;
  logic [7:0] r;
  task automatic put(input logic [7:0] v); r = v; endtask
  modport m (import put, output r);
endinterface
module writer (interface w, input logic clk, input logic [7:0] v);
  always @(posedge clk) w.put(v);
endmodule
module top (input logic clk, input logic [7:0] v);
  bus_t b ();
  writer wr (.w(b.m), .clk(clk), .v(v));
endmodule
