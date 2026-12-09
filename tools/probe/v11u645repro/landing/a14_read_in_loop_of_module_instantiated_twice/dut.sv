module leaf(output logic [1:0][3:0] o);
  let A = 1;
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = A;
  end
endmodule
module top(output logic [1:0][3:0] o, output logic [1:0][3:0] q);
  leaf u0 (.o(o));
  leaf u1 (.o(q));
endmodule
