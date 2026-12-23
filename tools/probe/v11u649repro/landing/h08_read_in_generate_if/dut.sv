package p;
  parameter int W = 4 + 4;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  if (W > 4) begin : g
    assign o = 8'd1;
  end else begin : h
    assign o = 8'd2;
  end
endmodule
