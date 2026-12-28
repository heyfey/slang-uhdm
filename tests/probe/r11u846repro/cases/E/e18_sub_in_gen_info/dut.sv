module s(input logic a, output logic o);
  assign o = a;
  $info("s");
endmodule
module m(input logic a, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    s u(a, o[i]);
  end
endmodule
