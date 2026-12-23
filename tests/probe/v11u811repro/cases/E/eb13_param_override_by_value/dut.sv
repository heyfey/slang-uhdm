module sub #(parameter logic [7:0] T [3] = '{default: 8'h5A}) (output logic [7:0] o);
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1);
  sub u1(.o(o1));
endmodule
