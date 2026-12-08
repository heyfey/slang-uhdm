module dut #(parameter int K = 9) (input logic a, input logic [31:0] b, output logic [31:0] o);
  localparam logic [7:0] PS = 8'd5;
  typedef enum logic [3:0] {E0, E1, E2} e_t;
  generate if (1) begin : g
    logic [31:0] lv;
    assign lv = 1'b1 ? (32'd3 inside {32'd1, 32'd3}) : 32'd0;
    assign o = lv;
  end endgenerate
endmodule
