module child #(parameter logic [3:0][7:0] P = '{8'h1F, 8'h2E, 8'h3D, 8'h4C}) (output logic [7:0] o);
  assign o = P[1];
endmodule
module dut (output logic [7:0] o);
  localparam logic [31:0] Q = 32'hA1B2C3D4;
  child #(.P(Q)) u (.o(o));
endmodule
