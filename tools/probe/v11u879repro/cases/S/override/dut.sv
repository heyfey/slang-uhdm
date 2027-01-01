module sub;
  parameter [8*4:1] S = "ab";
  localparam RU = S;
endmodule
module top;
  sub #(.S("xyz")) a();
endmodule
