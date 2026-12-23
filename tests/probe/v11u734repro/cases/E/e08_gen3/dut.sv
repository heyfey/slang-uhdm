package p;
  parameter int unsigned W = 7;
endpackage
module ch import p::*; #(parameter logic [W:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module dut (output logic [7:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    ch #(.P(8'(k))) u (.o(o[k]));
  end
endmodule
