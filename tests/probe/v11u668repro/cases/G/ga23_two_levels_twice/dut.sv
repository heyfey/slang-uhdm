module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module mid #(parameter logic [3:0] K = 4'b0000)(input logic [3:0] s, output logic [2:0] z);
  for (genvar i = 0; i < 3; i++) begin : g
    child u(.a(s ^ K[3:0] ^ i[3:0]), .y(z[i]));
  end
endmodule
module top(input logic [3:0] s, output logic [5:0] z);
  mid #(.K(4'b0011)) m0(.s(s), .z(z[2:0]));
  mid #(.K(4'b1100)) m1(.s(s), .z(z[5:3]));
endmodule
