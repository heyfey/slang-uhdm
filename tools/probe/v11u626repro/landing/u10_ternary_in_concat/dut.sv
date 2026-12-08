module dut #(parameter int K = 9) (input logic a, input logic [31:0] b, output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = {16'd0, (1'b1 ? 16'd5 : 16'd0)};
    assign o = lv;
  end
endmodule
