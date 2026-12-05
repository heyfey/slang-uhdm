module c #(parameter logic [1:0][15:0] P = '{16'd1, 16'd2}) (output logic [15:0] o);
  assign o = P[1];
endmodule
module dut (output logic [15:0] o);
  c #(.P(32'h00090008)) u (.o(o));
endmodule
