module top #(parameter int P = 0, parameter int Q = 3) (
    input logic [31:0] a,
    output logic [7:0] o8a, output logic [7:0] o8b, output logic [7:0] o8c,
    output logic [15:0] o16a, output logic [15:0] o16b,
    output logic [31:0] o32a, output logic [31:0] o32b, output logic [31:0] o32c,
    output logic [31:0] o32d, output logic [31:0] o32e,
    output logic [63:0] o64a, output logic [63:0] o64b,
    output logic signed [15:0] s16,
    output logic [7:0] g8a, output logic [7:0] g8b,
    output logic [31:0] g32a, output logic [31:0] g32b, output logic [31:0] g32c);
  typedef logic [11:0] t12;
  assign o8a = (P == 0) ? $clog2(Q + 30) : 8'd0;
  assign o8b = (P == 0) ? (4'd3 ^ 4'd5) : 8'd0;
  assign o8c = (P == 1) ? 8'd0 : $bits(t12);
  assign o16a = (P == 0) ? (3 - 5) : 16'd0;
  assign o16b = (P == 0) ? {2'b10, 2'b01} : 16'd0;
  assign o32a = (P == 0) ? (2 * 3) : '0;
  assign o32b = (P == 0) ? (3 < 5) : '0;
  assign o32c = (P == 0) ? (8'hF0 | 8'h0F) : '0;
  assign o32d = (P == 0) ? ((Q == 3) ? $clog2(17) : 2) : '0;
  assign o32e = (P == 0) ? (16'sd3 - 16'sd7) : '0;
  assign o64a = (P == 0) ? (32'd2 + 32'd3) : '0;
  assign o64b = (P == 0) ? ~32'd5 : '0;
  assign s16 = (P == 0) ? (4 - 9) : 16'sd0;
  if (1) begin : gb
    assign g8a = (P == 0) ? $clog2(Q + 30) : 8'd0;
    assign g8b = (P == 0) ? (4'd3 ^ 4'd5) : 8'd0;
    assign g32a = (P == 0) ? (3 - 5) : '0;
    assign g32b = (P == 1) ? '0 : (2 + 3);
    assign g32c = (P == 0) ? (3 < 5) : '0;
  end
endmodule
