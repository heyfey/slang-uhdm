interface bus #(parameter int unsigned W = 9) ();
  logic [W:0] data;
endinterface
module dut (output logic [9:0] q);
  bus b ();
  assign q = b.data;
endmodule
