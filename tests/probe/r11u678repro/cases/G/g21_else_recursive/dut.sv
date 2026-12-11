module top (output wire o);
  if (0) begin : t_e7_if
    wire h1; assign h1 = 1'b0;
  end else begin : t_e7
    if (0) begin : t_e7_if2
      wire h2; assign h2 = 1'b0;
    end else begin : t_e7_e
      if (1) begin : t_e7_c
        wire h3; assign h3 = 1'b0;
      end
    end
  end
endmodule
