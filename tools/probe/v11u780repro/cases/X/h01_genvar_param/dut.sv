module top #(parameter int P = 5) (output logic [31:0] o0, output logic [31:0] o1, output logic [31:0] o2);
  logic [31:0] v [3];
  for (genvar j = 0; j < 3; j++) begin : gl
    assign v[j] = j ^ P;
  end
  assign o0 = v[0];
  assign o1 = v[1];
  assign o2 = v[2];
endmodule
