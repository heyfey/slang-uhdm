`define SIG(NAME_) logic NAME_;
module leaf (input logic a, output logic o);
  `SIG(x)
  logic z;
  assign x = a;
  assign z = x;
  assign o = z;
endmodule
module dut (input logic a, output logic o);
  leaf u (.a(a), .o(o));
endmodule
