module child #(parameter int N = 2) (input logic [7:0] i, output logic [3:0][3:0][2:0] o);
  logic [3:0][3:0][2:0] m;
  for (genvar j = 0; j < 4 * N; j++) begin : h
    assign m[j / N][j % N] = j;
  end
  assign o = m;
endmodule
module top (input logic [7:0] i, output logic [3:0][3:0][2:0] o1, o2, o3);
  child u1 (.i(i), .o(o1));
  child #(.N(2)) u2 (.i(i), .o(o2));
  child #(.N(4)) u3 (.i(i), .o(o3));
endmodule
