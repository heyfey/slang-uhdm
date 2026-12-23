module leaf (input logic [3:0] d, output logic [3:0] o);
  assign o = d;
endmodule
module top #(parameter int P = 1) (input logic [3:0] d [3], output logic y);
  leaf u [3] (.d(d), .o());
  assign y = u[P].o[0];
endmodule
