// verifier 789 grid A (range query naming a dimension): the module instantiated twice in a generate-for
module sub(input logic [9:0] d [5], output logic [7:0] o);
  wire [7:0] n = $high(d, 2);
  assign o = n;
endmodule
module m(input logic [9:0] d [5], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    sub u (.d(d), .o(o[i]));
  end
endmodule
