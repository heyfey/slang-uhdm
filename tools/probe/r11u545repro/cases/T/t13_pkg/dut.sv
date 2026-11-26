package p;
  localparam logic [7:0] T [2] = '{8'hA5, 8'h3C};
endpackage
module top (output logic [7:0] o);
  assign o = p::T[1];
endmodule
