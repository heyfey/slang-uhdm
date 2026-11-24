module child(input logic a, output logic y); assign y = a; endmodule
module dut #(parameter int N = 2) (input logic a, output logic [3:0] y);
  if (1) begin : g
    child c1[N*2](.a(a), .y(y));
  end
endmodule
