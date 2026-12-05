module dut (input logic [3:0] a, output logic y);
  struct packed { logic [3:0] m; logic [1:0] n; } s;
  assign s = {a, 2'b00};
  always_comb begin
    y = 1'b0;
    foreach (s.m[i]) y = y ^ s.m[i];
  end
endmodule
