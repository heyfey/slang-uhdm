module dut(input [1:0] a, output logic [7:0] q);
  (* keep *) logic [7:0] m [0:3] = '{8'h1, 8'h2, 8'h3, 8'h4};
  assign q = m[a];
endmodule
