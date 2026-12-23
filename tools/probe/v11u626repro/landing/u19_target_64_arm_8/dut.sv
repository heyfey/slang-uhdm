module dut #(parameter int K = 9) (input logic a, input logic [63:0] b, output logic [63:0] o);
  if (1) begin : g
    logic [63:0] lv;
    assign lv = 1'b1 ? 8'd5 : 64'd0;
    assign o = lv;
  end
endmodule
