module b01_one_level ();
  parameter logic [3:0][1:0] P = '{2'd1, 2'd2, 2'd3, 2'd0};
  parameter logic [7:0] F = '{1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0, 1'b1, 1'b0};
  logic [3:0][1:0] o;
  assign o = P ^ F;
endmodule
