package pk;
  parameter int unsigned W = 33;
endpackage
module dut #(parameter logic [pk::W:0] P = 0) (output logic [7:0] o);
  assign o = 8'(P);
endmodule
