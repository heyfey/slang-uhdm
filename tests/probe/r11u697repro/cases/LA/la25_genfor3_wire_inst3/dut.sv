module m (input logic [3:0] x, output logic [3:0] y [3]);
  for (genvar g = 0; g < 3; g++) begin : gg
    wire [3:0] arr [2];
    assign arr = '{x, ~x};
    assign y[g] = arr[1];
  end
endmodule
module top (input logic [3:0] x, output logic [3:0] y [3], output logic [3:0] z [3], output logic [3:0] w [3]);
  m u1 (.x(x), .y(y));
  m u2 (.x(~x), .y(z));
  m u3 (.x(x ^ 4'h5), .y(w));
endmodule
