module top #(parameter [7:0] P = 5)(input logic [7:0] a, output logic o);
  assign o = (a == P);
endmodule
