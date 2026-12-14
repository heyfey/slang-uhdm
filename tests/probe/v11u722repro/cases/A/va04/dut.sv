module leaf #(parameter int P = 0) (output int o);
  assign o = P;
endmodule
module top (output int o);
  localparam logic [3:0][1:0] T = {4'ha, 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
