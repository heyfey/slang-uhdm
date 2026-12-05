module child (input logic a);
  logic [3:0] x;
  assign x = {4{a}};
endmodule
module dut (input logic a, output logic y);
  logic [7:0] x;
  child u (.a(a));
  assign x = '0;
  always_comb begin
    y = 1'b0;
    foreach (u.x[i]) y = y ^ u.x[i];
  end
endmodule
