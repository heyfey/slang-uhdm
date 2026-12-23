module m #(parameter int W = 2) (output logic [7:0] o);
  typedef logic [3:0][W-1:0] s_t;
  s_t v [2];
  assign v[0] = '1; assign v[1] = '0; assign o = 8'(v[0]);
endmodule
module top (output logic [7:0] o);
  m #(.W(4)) u (.o(o));
endmodule
