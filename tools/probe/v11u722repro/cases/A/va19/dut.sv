typedef logic [3:0][1:0] t_t;
module leaf #(parameter t_t P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam t_t T = {4'ha, 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
