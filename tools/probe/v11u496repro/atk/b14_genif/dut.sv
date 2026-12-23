package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module dut (output logic [3:0] o);
  import p1::*;
  if (X[0]) begin : g
    assign o = X;
  end else begin : h
    assign o = '0;
  end
endmodule
