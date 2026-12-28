module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y);
  sub u (.b(x inside {8'd1, 8'd2}));
endmodule
