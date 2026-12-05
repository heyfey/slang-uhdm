module child (input logic a);
  logic [3:0] x;
  assign x = {4{a}};
endmodule
module dut (input logic a, output logic y);
  child u (.a(a));
  always_comb begin
    y = 1'b0;
    foreach (u.x[i]) y = y ^ u.x[i];
  end
endmodule
