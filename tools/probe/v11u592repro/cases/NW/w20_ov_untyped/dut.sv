module ch #(parameter R = 1) (output logic [31:0] q);
  wire [7:0] n = R; assign q = n;
endmodule
module top (output logic [31:0] q);
  
  ch #(.R(4.0)) u(.q(q));
endmodule
