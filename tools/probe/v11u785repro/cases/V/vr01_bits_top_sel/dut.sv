// § ternArmSelLhsTop785v residue: a `$bits` arm is the constant Surelog's compile already folded (golden's Rhs is that object, with its location); ours is a fresh location-less constant, as on the base
module top #(parameter int K = 1) (output logic [7:0] y);
  logic [31:0] mem [2];
  assign mem[1] = (K == 1) ? $bits(logic [12:0]) : 32'd0;
  assign y = mem[1][7:0];
endmodule
