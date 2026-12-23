module leaf #(parameter [3:0] G = 9) (output logic [7:0] w);
  assign w = {G, 4'd6};
endmodule
module dut #(parameter [3:0] K = 3) (output logic [7:0] v);
  leaf #(.G(K)) u (.w(v));
endmodule
