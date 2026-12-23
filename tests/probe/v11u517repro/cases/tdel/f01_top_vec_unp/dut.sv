module top #(parameter int W = 4) (output logic [7:0] o);
  typedef logic [W-1:0] s_t;
  s_t v [2];
  assign v[0] = '1; assign v[1] = '0; assign o = 8'(v[0]);
endmodule
