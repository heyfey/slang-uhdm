module leaf (input logic [3:0] a, output logic [3:0] b);
  localparam type LT = logic [3:0];
  for (genvar i = 0; i < $bits(LT); i++) begin : g
    assign b[i] = a[i];
  end
endmodule
module dut (input logic [3:0] a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
