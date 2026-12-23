// v11u550 E/ea12_genblock
module top(output logic [15:0] o);
  enum {A = 3, B} e;
  if (1) begin : g
    assign o = B;
  end
endmodule
