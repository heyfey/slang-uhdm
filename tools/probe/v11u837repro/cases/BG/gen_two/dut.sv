typedef bit t0;
typedef t0 t1;
module top(input logic x, output logic signed [95:0] n, output logic w);
  for (genvar i = 0; i < 3; i++) begin : g
    assign n[i*32 +: 32] = $bits(t1);
  end
  assign w = x;
endmodule
