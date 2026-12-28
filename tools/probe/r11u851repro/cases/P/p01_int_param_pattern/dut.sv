module sub #(parameter int D = '{4,4}) (output logic [3:0] o);
  assign o = D[3:0];
endmodule
module top (output logic [3:0] o);
  sub #(.D(3)) u (.o(o));
endmodule
