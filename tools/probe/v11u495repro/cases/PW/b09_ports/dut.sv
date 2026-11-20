module b09_sub #(parameter logic [1:0][2:0][3:0] P = '{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}})
  (input logic [1:0][2:0][3:0] i, output logic [23:0] o);
  assign o = i ^ P;
endmodule
module b09_ports (output logic [23:0] o0, output logic [23:0] o1);
  b09_sub u0 (.i('{'{4'h1, 4'h2, 4'h3}, '{4'h4, 4'h5, 4'h6}}), .o(o0));
  b09_sub #(.P('{'{4'h9, 4'h8, 4'h7}, '{4'h6, 4'h5, 4'h4}})) u1 (.i(24'h0), .o(o1));
endmodule
