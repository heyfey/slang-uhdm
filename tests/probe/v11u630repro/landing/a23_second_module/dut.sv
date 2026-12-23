module leaf #(parameter [3:0] G = 9) (output logic [7:0] w);
  assign w = {G, 4'd6};
endmodule
module dut #(parameter [3:0] G = 3) (output logic [7:0] w, output logic [7:0] v);
  leaf #(.G(4'd12)) u (.w(v));
  assign w = {G, 4'd1};
endmodule
