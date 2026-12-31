module sub (input ['d4 + 'b110 : 0] i, output logic ['h2 + 'h1 : 0] o);
  wire ['d4 + 'b110 : 0] w;
  logic u ['d1 + 'd2 : 0];
  typedef logic ['d2 + 'd3 : 0] t_t;
  t_t t;
  parameter ['d4 + 'd3 : 0] P = 0;
  assign o = 0;
endmodule
module top;
  wire [10:0] a;
  wire [3:0] b;
  sub s (.i(a), .o(b));
endmodule
