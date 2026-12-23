module c #(parameter int Y [3] = '{0, 0, 0}) (output logic [7:0] o);
  assign o = Y[1];
endmodule
module dut #(parameter int X [3] = '{1, 2, 3}) (output logic [7:0] o);
  c #(.Y(X)) u (.o(o));
endmodule
