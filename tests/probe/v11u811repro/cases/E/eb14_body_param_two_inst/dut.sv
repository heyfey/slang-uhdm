module sub(output logic [7:0] o);
  parameter logic [7:0] T [3] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.T('{8'h1, 8'h2, 8'h3})) u1(.o(o1));
  sub u2(.o(o2));
endmodule
