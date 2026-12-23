localparam U = {4'd1};
module leaf(); endmodule
module mid #(parameter D = 0) ();
  if (D == 1) begin : a
    leaf u();
  end
endmodule
module top();
  mid #(.D(U)) m();
endmodule
