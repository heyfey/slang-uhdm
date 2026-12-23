module wrap #(parameter int B = 6) (input logic [7:0] x, output logic [7:0] w);
  assign w = x[0 +: 4] + 1;
endmodule
module dut (input logic [7:0] x, output logic [7:0] w);
  wrap u (.x(x), .w(w));
endmodule
