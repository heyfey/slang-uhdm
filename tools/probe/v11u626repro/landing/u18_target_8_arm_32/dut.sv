module dut #(parameter int K = 9) (input logic a, input logic [7:0] b, output logic [7:0] o);
  if (1) begin : g
    logic [7:0] lv;
    assign lv = 1'b1 ? 32'd5 : 8'd0;
    assign o = lv;
  end
endmodule
