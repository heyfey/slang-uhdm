module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module hold #(parameter int W = 2) (input logic [W-1:0] i, output logic [3:0] o);
  typedef logic [W-1:0] w_t;
  leaf #(.T(w_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  hold #(.W(4)) h (.i(i), .o(o));
endmodule
