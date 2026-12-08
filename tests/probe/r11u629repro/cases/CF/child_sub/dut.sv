module c #(parameter int unsigned W = 8) (output logic [7:0] o);
  assign o = 8'(3) - W'(5);
endmodule
module dut (output logic [7:0] o);
  c u(.o(o));
endmodule
