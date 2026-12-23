package p;
  parameter int W = 2 + 2;
endpackage
module dut(output logic [3:0] o);
  import p::*;
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = 1'b1;
  end
endmodule
