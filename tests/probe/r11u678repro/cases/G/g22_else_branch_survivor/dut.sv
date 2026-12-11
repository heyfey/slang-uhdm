module top (output wire o);
  if (0) begin : v2_if
    wire a; assign a = 1'b0;
  end else begin : v2
    if (0) begin : v2_t
      wire b; assign b = 1'b0;
    end else begin : v2_e
      wire c; assign c = 1'b0;
    end
  end
endmodule
