module sub #(parameter logic [7:0] P = 8'ha5) (input logic [2:0] x, output logic [1:0] o);
  localparam logic [7:0] L = P;
  assign o = P[x +: 2] & 2'b11;
endmodule
module dut (input logic [2:0] x, output logic [1:0] o);
  sub u (.x(x), .o(o));
endmodule
