localparam [7:0] R = {2{4'd5}};
module leaf(); endmodule
module mid #(parameter D = 0) ();
  if (D == 8'h55) begin : a
    leaf u();
  end
endmodule
module top();
  mid #(.D(R)) m();
endmodule
