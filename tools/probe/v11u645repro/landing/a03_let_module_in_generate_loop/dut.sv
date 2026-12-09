module leaf(output logic [3:0] o);
  let A = 1;
  assign o = A;
endmodule
module top(output logic [1:0][3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf u (.o(o[i]));
  end
endmodule
