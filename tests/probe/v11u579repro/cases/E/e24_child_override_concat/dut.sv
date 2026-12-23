module child #(parameter logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C}) (output logic [7:0] o);
  assign o = P[1];
endmodule
module dut #(parameter logic [7:0] A = 8'h77) (output logic [7:0] o);
  child #(.P({A, A, 8'h01, 8'h02})) u (.o(o));
endmodule
