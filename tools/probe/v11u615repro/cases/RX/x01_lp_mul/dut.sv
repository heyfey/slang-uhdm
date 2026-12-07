class C #(parameter W = 4'h4);
  logic [W-1:0] x;
endclass
module mid #(parameter Q = 4'h4) ();
  child #(.W(Q * 2)) c();
endmodule
module child #(parameter W = 4'h4) ();
endmodule
module top;
  localparam P = 4'd3 * 4'd3;
  child #(.W(P)) u();
endmodule
