module sub (output logic [7:0] o);
  localparam logic [7:0] T [2] = '{8'h1, 8'h2};
  assign o = T[1];
endmodule
module top (output logic [7:0] o, output logic [7:0] p);
  sub a (.o(o));
  sub b (.o(p));
endmodule
