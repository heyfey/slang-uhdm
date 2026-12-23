parameter int UP = 5;
module child(output logic [7:0] o);
  assign o = UP;
endmodule
module top(output logic [7:0] o);
  if (1) begin : g
    child u(.o(o));
  end
endmodule
