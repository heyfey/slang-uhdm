module top (output wire o);
  if (0) begin : t_e1_if
    wire b1; assign b1 = 1'b0;
  end else begin : t_e1
    if (1) begin : t_e1_c
      wire b2; assign b2 = 1'b0;
    end
  end
endmodule
