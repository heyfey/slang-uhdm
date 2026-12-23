localparam W = 8;
localparam [W-1:0] K = {4'd3, 4'd5};
localparam [W:0] R = {3{3'b101}};
localparam logic [3:0] T = {2'b10, 2'b01};
localparam U = {4'h2, 4'h1};
module leaf(); endmodule
module mid #(parameter P = K, parameter Q = T) ();
  localparam L = R;
  if (P == 8'h35) begin : a
    leaf u();
  end
  else begin : b
    leaf v();
  end
  if (L == 9'b101101101) begin : c
    leaf u();
  end
  for (genvar i = 0; i < Q[1:0]; i++) begin : g
    leaf u();
  end
endmodule
module top();
  parameter D = K;
  parameter E = U;
  mid m0();
  mid #(.P(8'h36)) m1();
  if (E == 8'h21) begin : t
    leaf u();
  end
endmodule
