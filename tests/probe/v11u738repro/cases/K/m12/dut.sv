`define SIG(NAME_) logic NAME_;
module leaf (input logic a, output logic o);
  `SIG(x)
  logic z;
  assign x = a; assign z = a;
  assign o = x | z;
endmodule
module dut (input logic a, output logic [1:0] o);
  leaf u0 (.a(a), .o(o[0]));
  leaf u1 (.a(a), .o(o[1]));
endmodule
