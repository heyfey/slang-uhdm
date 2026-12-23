module a09_sub (iw, ol);
  parameter int P = 2;
  input  wire  [3:0] iw [P];
  output logic [3:0] ol [P];
  assign ol = iw;
endmodule
module a09_nonansi ();
  wire [3:0] x [2];
  logic [3:0] y [2];
  a09_sub u (.iw(x), .ol(y));
endmodule
