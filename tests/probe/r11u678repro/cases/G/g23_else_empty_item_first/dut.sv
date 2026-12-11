module top (output wire o);
  if (0) begin : x_if
    wire a; assign a = 1'b0;
  end else begin : x_e
    ;
    if (1) begin : x_c
      wire b; assign b = 1'b0;
    end
  end
endmodule
