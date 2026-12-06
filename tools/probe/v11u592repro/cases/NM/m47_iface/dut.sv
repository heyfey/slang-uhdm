interface ifc ();
  localparam real P = 300.0;
  wire [7:0] n = P;
endinterface
module top (output logic [31:0] q);
  ifc i();
  assign q = i.n;
endmodule
