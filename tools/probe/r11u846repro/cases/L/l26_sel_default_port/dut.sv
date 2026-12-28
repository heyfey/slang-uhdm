module top (input logic [7:0] b, output logic [7:0] y);
  let w(x = 8'd1) = 8'(x[0]);
  sub ui(.a(w()), .o(y));
endmodule
module sub(input logic [7:0] a, output logic [7:0] o);
  assign o = a;
endmodule
