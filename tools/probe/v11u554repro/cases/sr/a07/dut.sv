// a packed-array parameter relayed two hops (not a struct: the law abstains)
module leaf #(parameter logic [1:0][7:0] T = '0) (output logic [7:0] o);
  assign o = T[1];
endmodule
module mid #(parameter logic [1:0][7:0] T = '0) (output logic [7:0] o);
  leaf #(.T(T)) u (.o(o));
endmodule
module dut (output logic [7:0] o);
  localparam logic [1:0][7:0] L = '{8'h12, 8'h34};
  mid #(.T(L)) m (.o(o));
endmodule
