localparam AW = 16;
localparam [AW:0] MAP = {AW};
module leaf(); endmodule
module low #(parameter E = 0) ();
  if (E == 17'd16) begin : a
    leaf u();
  end
endmodule
module mid #(parameter D = 0) ();
  low #(.E(D)) l();
endmodule
module top();
  mid #(.D(MAP)) m();
endmodule
