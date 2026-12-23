module wrap #(parameter int W = 4) (input logic [7:0] x, output logic [7:0] w);
  assign w = x[W-1:0] + 1;
endmodule
module dut (input logic [7:0] x, output logic [7:0] w);
  wrap u (.x(x), .w(w));
endmodule
