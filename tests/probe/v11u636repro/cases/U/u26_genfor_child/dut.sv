parameter int UP = 5;
module ch(output logic [7:0] o);
  assign o = UP;
endmodule
module top(output logic [7:0] o [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    ch c(.o(o[k]));
  end
endmodule
