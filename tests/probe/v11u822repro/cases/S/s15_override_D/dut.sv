module m #(parameter int unsigned D = 32) (output logic [31:0] o);
  localparam bit [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
module top (output logic [31:0] o1, output logic [31:0] o2);
  m #(.D(128)) u1 (.o(o1));
  m #(.D(16)) u2 (.o(o2));
endmodule
