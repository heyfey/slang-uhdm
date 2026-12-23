module child(output [7:0] o);
  parameter A = 4'd3;
  localparam B = A + 4'd1;
  assign o = B;
endmodule
module top(output [7:0] o);
  child c(.o(o));
  defparam c.A = 4'd15;
endmodule
