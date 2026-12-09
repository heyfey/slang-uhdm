module top(input logic [3:0] b, output logic [3:0] o);
  let A = 3;
  always_comb begin
    o = 0;
    for (int i = 0; i < A; i++) o = o + b;
  end
endmodule
