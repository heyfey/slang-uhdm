module e (input logic [3:0] a, output logic [3:0] y); assign y = a << 1; endmodule
module mid #(parameter int N = 2) (input logic [4*N*3-1:0] a, output logic [4*N*3-1:0] y);
  for (genvar g = 0; g < 3; g++) begin : gg
    e ea [N-1:0] (.a(a[g*4*N +: 4*N]), .y(y[g*4*N +: 4*N]));
  end
endmodule
module dut (input logic [23:0] a, output logic [23:0] y, z);
  mid #(2) m1 (.a(a), .y(y));
  mid #(2) m2 (.a(y), .y(z));
endmodule
