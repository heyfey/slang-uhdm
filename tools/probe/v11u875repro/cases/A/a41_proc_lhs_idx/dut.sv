module top(input [10:0] v, input w, output logic [10:0] o);
  parameter [3:0] P = 8;
  always_comb begin
    o = 0;
    o[P] = w;
  end
endmodule
