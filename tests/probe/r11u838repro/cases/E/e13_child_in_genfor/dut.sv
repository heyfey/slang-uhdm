module sub(input enum logic [1:0] {A, B} p, output logic o);
  assign o = 1'b0;
endmodule

module top(output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u(.p(), .o(o[i]));
  end
endmodule
