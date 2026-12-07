module top (output logic o);
  (* keep = 1 *) logic w;
  (* keep = 2 *) logic w2;
  assign w = 1'b1; assign w2 = w; assign o = w2;
endmodule
