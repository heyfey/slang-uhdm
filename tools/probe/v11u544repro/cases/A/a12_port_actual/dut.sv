module sub (input logic [3:0][7:0] i, output logic [7:0] o);
  assign o = i[1];
endmodule
module dut #(parameter int P = 5) (input logic [7:0] x, output logic [7:0] o);
  sub u (.i('{P, 2, x, 4}), .o(o));
endmodule
