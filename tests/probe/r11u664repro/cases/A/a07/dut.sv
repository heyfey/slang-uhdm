module child(input logic c, wire y);
  assign y = c;
endmodule
module dut(input logic c, output [4:0] o);
  child u0(.c(c), .y(o[0]));
  child u1(.c(c), .y(o[1]));
  for (genvar i = 2; i < 5; i++) begin : g
    child u(.c(c), .y(o[i]));
  end
endmodule
