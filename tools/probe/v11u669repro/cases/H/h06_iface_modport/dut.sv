interface bus #(parameter W = 8) (input logic clk);
  logic [W-1:0] data; logic vld;
  modport src (output data, vld, input clk);
  modport snk (input data, vld, clk);
endinterface
module tx (bus.src b); always_ff @(posedge b.clk) begin b.data <= b.data + 1; b.vld <= 1'b1; end endmodule
module rx (bus.snk b, output logic [7:0] q); always_ff @(posedge b.clk) if (b.vld) q <= b.data; endmodule
module dut (input logic clk, output logic [7:0] q0, q1);
  bus #(8) b0 (clk); bus #(8) b1 (clk);
  tx t0 (b0); rx r0 (b0, q0);
  tx t1 (.b(b1.src)); rx r1 (.b(b1.snk), .q(q1));
endmodule
