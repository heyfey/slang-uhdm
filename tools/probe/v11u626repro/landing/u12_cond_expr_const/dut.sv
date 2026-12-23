module dut #(parameter int K = 9) (input logic a, input logic [31:0] b, output logic [31:0] o);
  if (1) begin : g
    logic [31:0] lv;
    assign lv = (1 == 1) ? 32'd5 : 32'd0;
    assign o = lv;
  end
endmodule
