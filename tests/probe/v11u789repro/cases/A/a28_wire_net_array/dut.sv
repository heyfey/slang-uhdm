// verifier 789 grid A (range query naming a dimension): a wire array declared in the module (not a port)
module m(output logic [7:0] o);
  wire [4:2] d [6];
  wire [7:0] n = $low(d, 2);
  assign o = n;
endmodule
