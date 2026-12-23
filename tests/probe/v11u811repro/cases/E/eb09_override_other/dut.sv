module sub #(parameter int W = 1) (output logic [7:0] o);
  localparam logic [7:0] T [3] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.W(2)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
