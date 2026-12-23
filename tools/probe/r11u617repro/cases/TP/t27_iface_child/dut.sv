interface ich #(parameter type T = logic) ();
  T sig;
endinterface
module dut (output logic [31:0] w);
  localparam int TW = 44;
  typedef logic [TW-1:0] tag_t;
  ich #(.T(tag_t)) i ();
  assign w = 0;
endmodule
