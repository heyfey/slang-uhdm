parameter int U = 7;
module top (output logic [7:0] o);
  localparam int U2 = U + 1;
  assign o = U2;
  sub s();
endmodule
module sub;
  localparam int U = 3;
  logic [U:0] w;
  assign w = '0;
endmodule
